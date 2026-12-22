import AustrianLawLean.EStG.LohnkontoEinbehaltung

/-!
# Lohnkonto, Aufrollen und Einbehaltung (§§ 76, 77, 78 EStG 1988): Allaussagen statt Einzelwerte

Dieses Modul beweist Aussagen über `EStG.LohnkontoEinbehaltung` für **alle** Eingaben (Daten, Beträge, Umstände), wo das Ausgangsmodul einzelne Werte mit
`decide` prüft. Es ändert keine Definition und fügt dem Gesetzestext nichts hinzu; Wortlaut, Dokumentnummern und Fassungsdatum (geltende Fassung vom
15. Dezember 2026, § 76 `NOR40263371`, § 77 `NOR40274897`, § 78 `NOR40205208`) stehen im Kopf von `EStG.LohnkontoEinbehaltung`. Neue wörtliche Zitate enthält
dieses Modul nicht. Alle Sätze gelten für das **Modell**, nicht unmittelbar für den Gesetzestext; was ein Satz über das Gesetz sagt, steht in seinem Docstring.
Sätze, die nur eine Definition entfalten oder umstellen, sind als ‚ausgewiesen‘ gekennzeichnet (im Docstring) und tragen die Befunde nicht allein: `lohnkonto_frist_tagunabhaengig`, `neuberechnungImMonat_tagunabhaengig`, `kontrollsechstel_mono`, `aufrollung_gleich`, `abrechnungVollstaendig_gdw`, `abrechnungRechtzeitig_refl_mono`, `pflichtangaben_mem_gdw`, `lohnzahlungszeitraum_tag_gdw`, `lohnzahlungszeitraum_monat_gdw`, `lohnzahlungszeitraum_none_gdw`, `einbehaltung_ja_gdw`, `einbehaltung_dritter_ohne_wissen_offen`, `einbehaltungszeitpunkt_gdw`, `neuberechnungAbs4_wert`, `aufrollung_ueber`, `aufrollung_unter`, `vorjahresbezug_nicht_geregelt_gdw`, `aufrollung_abs10_ergibt_kontrollsechstel` (Umstellung von `aufrollung`, kein Satz über § 67), `einbehaltungszeitpunkt_wie_lohnkonto` (zwei gleiche Datumsausdrücke), `neuberechnungAbs4_some_gdw`, `lohnsteuer_gedeckt` (folgt daraus, dass der Rückbehalt als Rest des Fehlbetrags definiert ist; ob er tatsächlich möglich ist, sagt der Satz nicht), `lohnsteuer_genau_gedeckt_gdw`.

## Rechtsprechung

Keine eigene Abfrage: Das Ausgangsmodul nennt für §§ 76 bis 78 EStG nur RS0123007 (Finanzstrafrecht, nicht modelliert). Alle Sätze dieses Moduls sind
Eigenschaften des Modells, keine Rechtsprechungssätze.

## Befunde

* **Lohnkonto (`lohnkonto_frist_folgemonat`, `lohnkonto_frist_gueltig`, `lohnkonto_frist_tagunabhaengig`, `lohnkonto_rechtzeitig_gdw`):** Für jedes Dienstverhältnis, das in einem Monat 1 bis 12 beginnt,
  ist die Frist der 15. des Folgemonats (im Dezember der 15. Jänner des Folgejahres), ein gültiges Datum nach dem Beginn; sie hängt nicht vom Tag des Beginns ab (Beginn am 1. oder 31. desselben Monats:
  dieselbe Frist). Das Lohnkonto ist genau dann rechtzeitig, wenn es nicht nach dem 15. des Folgemonats geführt wird.
* **Pflichtangaben (`pflichtangaben_mem_gdw`, `pflichtangaben_immer`, `pflichtangaben_mono`, `pflichtangaben_laenge`, `pflichtangaben_laenge_grenzen`):** die Angaben Name, Sozialversicherungsnummer (bei nicht vergebener Nummer das Geburtsdatum, `LohnkontoEinbehaltung.kennung`) und Wohnsitz stehen bei jedem Dienstverhältnis im Lohnkonto,
  jede der sieben weiteren Angaben genau dann, wenn ihr Umstand vorliegt; mehr Umstände verlangen nie weniger Angaben; höchstens zehn.
* **Lohnzahlungszeitraum (`lohnzahlungszeitraum_tag_gdw`, `lohnzahlungszeitraum_monat_gdw`, `lohnzahlungszeitraum_none_gdw`):** Kalendertag genau dann, wenn die Beschäftigung im Monat beginnt oder endet oder ein Teil des Lohns
  ausgeschieden wird; Kalendermonat nur bei durchgehender Beschäftigung ohne beides; sonst sagt § 77 nichts (`none`). Beginn oder Ende im Monat gehen der Durchgehendheit vor (Lesart: Satz 2 als Ausnahme zu Satz 1).
* **Neuberechnung nach Abs 4 (`neuberechnungAbs4_some_gdw`, `neuberechnungAbs4_wert`, `bemessungAbs4_eigenschaften`, `neuSteuerCent_mono`, `neuSteuer_bis_620_null`, `neuSteuer_hoechstens_6`, `neuSteuer_hoechstens_30`, `neuSteuer_grenze30_anheben`,
  `neuberechnungAbs4_freigrenze_enger`):** Das Ergebnis ist genau dann `some`, wenn der Arbeitnehmer ständig von diesem Arbeitgeber bezieht und das Jahressechstel über der Freigrenze, aber nicht über 25 000 Euro liegt;
  die Steuer fällt mit steigender Bemessungsgrundlage nie, ist bis 620 Euro null und nie höher als 6 vH der 620 Euro übersteigenden und 30 vH der 2 490 Euro (2027: 2 547 Euro) übersteigenden Bemessungsgrundlage.
  Eine höhere Grenze von 30 vH (2027) macht die Steuer bei jeder Bemessungsgrundlage nie höher; eine höhere Freigrenze (2027) liefert nur seltener einen Betrag, nie häufiger (`none` heißt: Abs 4 nennt keinen Betrag, nicht: die Neuberechnung ist unzulässig).
  Die Bemessungsgrundlage (`bemessungAbs4Cent`) fällt nie mit höheren sonstigen Bezügen, steigt nie mit höheren Beiträgen und ist nie höher als die sonstigen Bezüge.
* **Nicht geprüft in Abs 4:** Das Verbot des § 77 Abs 3 letzter Satz bei Krankengeld ist keine Eingabe von `neuberechnungAbs4Cent`; die Sätze zur Neuberechnung gelten, soweit es nicht greift.
* **Zeitpunkt (`neuberechnungImMonat_tagunabhaengig`, `neuberechnungMitZeitpunkt_ausserhalb`, `neuberechnungMitZeitpunkt_im_monat`):** Es zählt nur Jahr und Monat des letzten sonstigen Bezuges, nie der Tag;
  außerhalb dieses Monats gibt das Modell immer `none` (der Text sagt dort nichts).
* **Kontrollsechstel (`kontrollsechstel_abrunden`, `kontrollsechstel_mono`, `ausnahme_gdw_nicht_keine`, `aufrollung_gleich`, `aufrollung_ueber`, `aufrollung_unter`, `aufrollung_z2_ausnahmenfrei`,
  `aufrollung_jede_ausnahme_gleich`, `aufrollung_ausnahme_nie_abs10`, `aufrollung_abs10_ergibt_kontrollsechstel`):** Das Kontrollsechstel ist das abgerundete Sechstel;
  eine Ausnahme der Z 1 befreit nie von Z 2 (Lesart, siehe Ausgangsmodul ‚Spannungen‘), und welche der zehn Ausnahmen vorliegt, ändert das Ergebnis nie. Jeder nach Abs 10 aufzurollende Betrag ist positiv, und
  danach liegt der mit festen Sätzen versteuerte Betrag genau auf dem Kontrollsechstel.
  **Grenze bei Z 2:** Das Ausgangsmodul gibt die ganze Differenz zum Kontrollsechstel aus, sobald überhaupt etwas nach Abs 10 besteuert wurde; es begrenzt sie nicht auf diese Bezüge. Ob der Text
  (‚entsprechende sonstige Bezüge‘) eine solche Begrenzung verlangt, ist offen.
* **Bezüge für das Vorjahr (`vorjahresbezug_nicht_geregelt_gdw`, `vorjahresbezug_jaenner_februar`, `vorjahresbezug_aufgerollt_gdw`, `vorjahresbezug_nach_frist_unabhaengig`):**
  Geregelt ist nur die Auszahlung im Jänner oder bis einschließlich 15. Februar des Folgejahres; dort entscheidet allein, ob aufgerollt wird; danach und in jedem anderen Jahr bleibt es `nichtGeregelt`, gleich ob aufgerollt wird.
* **Einbehaltung (`einbehaltung_nie_nein`, `einbehaltung_ja_gdw`, `einbehaltung_dritter_ohne_wissen_offen`, `einbehaltung_monoton`):** Das Modell antwortet nie `nein`: Wer die Lohnsteuer nicht sicher einbehalten muss,
  bekommt `offen` (Schweigen des Textes ist nicht ‚nein‘); `ja` bei Lohn, Vorschuss, vorläufiger Zahlung und Krankenversorgung unabhängig von der Wertung, bei Dritten nur bei Wissen oder Wissenmüssen;
  ein feststehendes Ergebnis bleibt; nur `offen` kann sich zu `ja` verfeinern (Verfeinerung).
* **Zeitpunkt der Einbehaltung (`einbehaltungszeitpunkt_gdw`, `einbehaltungszeitpunkt_finanzamt`, `einbehaltungszeitpunkt_mono`, `einbehaltungszeitpunkt_wie_lohnkonto`, `einbehaltungszeitpunkt_15`):** Erst bei der Lohnabrechnung darf
  genau dann einbehalten werden, wenn regelmäßig Abschläge gezahlt werden, das Finanzamt nichts anordnet und die Abrechnung nicht nach dem 15. des Folgemonats liegt; eine frühere Abrechnung schadet nie;
  die Frist ist dieselbe wie beim Lohnkonto (§ 76 Abs 1 Satz 1, jeweils der 15. des Folgemonats). Die 15. ist hier ohne Verschiebung gerechnet; nach § 108 Abs 3 BAO rückt ein Fristende an einem Samstag, Sonntag, Feiertag, Karfreitag oder 24. Dezember auf den nächsten anderen Tag
  (`einbehaltungszeitpunkt_15_sonntag`, Beispiel, kein Satz über das Gesetz).
* **Mittelmangel und Fehlbetrag (`bemessungsbetrag_hoechstens`, `bemessungsbetrag_steuer_nie_hoeher`, `fehlbetrag_eigenschaften`, `lohnsteuer_gedeckt`, `lohnsteuer_genau_gedeckt_gdw`, `zurueckzubehalten_hoechstens`):**
  Die Bemessung nach dem tatsächlich ausgezahlten Betrag ist nie höher als die nach dem vereinbarten, und damit (für jede nicht fallende Steuerfunktion) nie die Steuer. Barlohn, Zahlung des Arbeitnehmers und der als Rest definierte Rückbehalt
  decken rechnerisch die Lohnsteuer (ausgewiesen, folgt aus der Definition); sie treffen sie genau dann, wenn der Barlohn nicht darüber liegt und der Arbeitnehmer nicht mehr zahlt als den Fehlbetrag.
* **Abrechnung (`abrechnungVollstaendig_gdw`, `abrechnung_mono`, `abrechnung_zusatz_schadet_nie`, `abrechnung_fehlt_eine`, `abrechnungRechtzeitig_refl_mono`):** Vollständig ist sie genau dann, wenn jede der sieben Pflichtangaben enthalten ist;
  weitere Angaben schaden nie, das Fehlen jeder einzelnen macht sie unvollständig.

**Annahmen und Lesarten:** Wie im Ausgangsmodul (dessen ‚Spannungen‘ sie ausführen): Beträge in Cent; die 15. ist hier ohne Verschiebung gerechnet (§ 108 Abs 3 BAO, § 210 Abs 3 BAO); die Ausnahmen der Z 1 gelten nicht für Z 2;
der Nebensatz ‚wenn der Arbeitgeber weiß oder wissen muss‘ (§ 78 Abs 1 Satz 2) wird nur auf Vergütungen Dritter bezogen (der Satzbau erlaubt auch den Bezug auf die ganze Aufzählung); die Angabe ‚Pauschbetrag und Kostenbeiträge‘ (§ 76 Abs 1 Strich 9) ist nur
bei angefallenem Pauschbetrag nötig (der Text nennt keine Bedingung); für ein Jahressechstel über 25 000 Euro nennt Abs 4 keinen Betrag (`none`); `regelmaessigAbschlag` fasst ‚regelmäßig nur in ungefährer Höhe in Teilbeträgen‘ und ‚erst für den Kalendermonat eine genaue Lohnabrechnung‘ zusammen;
§ 77 Abs 5 Satz 2 wird nur auf Auszahlungen bis zum 15. Februar bezogen (Anschluss an Satz 1; der Wortlaut sagt das nicht ausdrücklich). Sätze zu Daten gelten für gültige Monate (1 bis 12), soweit sie es nennen.

## Nicht modelliert

* Alles, was `EStG.LohnkontoEinbehaltung` ‚Nicht modelliert‘ nennt (§ 76 Abs 2, Verordnungsermächtigung) und die Lohnsteuer selbst (§ 66, Eingabe).
* Keine Sätze zu `LohnkontoEinbehaltung.kennung` (Fallunterscheidung auf zwei Werte, im Ausgangsmodul vollständig mit `decide` belegt).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 76, 77, 78 EStG 1988 (Allaussagen zu Lohnkonto, Aufrollen, Kontrollsechstel, Einbehaltung und Abrechnung) | `neuSteuer_hoechstens_6`, `neuSteuer_grenze30_anheben`, `neuSteuerCent_mono`, `aufrollung_jede_ausnahme_gleich`

namespace AustrianLawLean.EStG.LohnkontoEinbehaltung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.EStG.Sonderzahlungen (Werte)

/-! ## Lohnkonto (§ 76) -/

/-- **Satz (Frist, Folgemonat):** Beginnt das Dienstverhältnis in einem Monat (auch ungültige Monatsnummern ändern daran nichts), ist die Frist der 15. des Folgemonats, im Dezember der 15. Jänner des Folgejahres
    (Monatsindex um eins größer). -/
theorem lohnkonto_frist_folgemonat (b : Datum) :
    (lohnkontoSpaetestensAb b).tag = 15 ∧
    12 * (lohnkontoSpaetestensAb b).jahr + (lohnkontoSpaetestensAb b).monat = 12 * b.jahr + b.monat + 1 := by
  refine ⟨rfl, ?_⟩
  simp only [lohnkontoSpaetestensAb]
  omega

/-- Hilfssatz (ausgewiesen): die Felder der Frist. -/
theorem lohnkontoSpaetestensAb_felder (b : Datum) :
    (lohnkontoSpaetestensAb b).jahr = b.jahr + b.monat / 12 ∧
    (lohnkontoSpaetestensAb b).monat = b.monat % 12 + 1 ∧ (lohnkontoSpaetestensAb b).tag = 15 := ⟨rfl, rfl, rfl⟩

/-- **Satz (die Frist ist ein gültiges Datum nach dem Beginn):** Für jeden Beginn in einem Monat von 1 bis 12 (jeden Tag) ist `lohnkontoSpaetestensAb` ein gültiges Datum und liegt streng nach dem Beginn. -/
theorem lohnkonto_frist_gueltig (b : Datum) (h1 : 1 ≤ b.monat) (h2 : b.monat ≤ 12) :
    (lohnkontoSpaetestensAb b).gueltig = true ∧ Datum.lt b (lohnkontoSpaetestensAb b) = true := by
  have := Datum.tageImMonat_28_31 (lohnkontoSpaetestensAb b).jahr (lohnkontoSpaetestensAb b).monat
    (by have := lohnkontoSpaetestensAb_felder b; omega) (by have := lohnkontoSpaetestensAb_felder b; omega)
  have := lohnkontoSpaetestensAb_felder b
  constructor
  · simp only [Datum.gueltig, Bool.and_eq_true, decide_eq_true_eq]
    omega
  · simp only [Datum.lt, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq]
    omega

/-- **Satz (der Tag des Beginns spielt keine Rolle; ausgewiesen):** Beginn am 1. oder am 31. desselben Monats: dieselbe Frist. -/
theorem lohnkonto_frist_tagunabhaengig (b : Datum) (t : Nat) :
    lohnkontoSpaetestensAb { b with tag := t } = lohnkontoSpaetestensAb b := rfl

/-- **Satz (rechtzeitig genau bis zum 15.; für ein Führungsdatum in einem Monat 1 bis 12):** Wird das Lohnkonto in dem Monat geführt, in dem die Frist liegt, ist es genau dann rechtzeitig, wenn der Tag höchstens 15 ist; in einem früheren Monat
    ist es immer rechtzeitig, in einem späteren nie. -/
theorem lohnkonto_rechtzeitig_gdw (b g : Datum) (hg1 : 1 ≤ g.monat) (hg2 : g.monat ≤ 12) :
    lohnkontoRechtzeitig b g = true ↔
      12 * g.jahr + g.monat < 12 * (lohnkontoSpaetestensAb b).jahr + (lohnkontoSpaetestensAb b).monat ∨
      (12 * g.jahr + g.monat = 12 * (lohnkontoSpaetestensAb b).jahr + (lohnkontoSpaetestensAb b).monat ∧
        g.tag ≤ 15) := by
  have := lohnkontoSpaetestensAb_felder b
  simp only [lohnkontoRechtzeitig, Datum.le, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq]
  omega

/-- Beispiel zu `lohnkonto_frist_folgemonat` und `lohnkonto_rechtzeitig_gdw`: Beginn am 31. Dezember 2026: Frist 15. Jänner 2027; der 15. genügt, der 16. nicht. -/
example : lohnkontoSpaetestensAb ⟨2026, 12, 31⟩ = ⟨2027, 1, 15⟩ ∧
    lohnkontoRechtzeitig ⟨2026, 12, 31⟩ ⟨2027, 1, 15⟩ = true ∧ lohnkontoRechtzeitig ⟨2026, 12, 31⟩ ⟨2027, 1, 16⟩ = false := by decide

/-- **Satz (Pflichtangaben, genau; ausgewiesen):** Eine Angabe steht genau dann im Lohnkonto, wenn sie eine der drei immer geforderten ist oder ihr Umstand vorliegt. -/
theorem pflichtangaben_mem_gdw (u : Umstaende) (a : Angabe) :
    a ∈ pflichtangaben u ↔
      (a = .name ∨ a = .sozialversicherungsnummer ∨ a = .wohnsitz) ∨
      (a = .absetzbetragUndKinderzuschlaegeLautAntrag ∧ u.absetzbetragBeantragt = true) ∨
      (a = .partnerBeiAlleinverdiener ∧ u.alleinverdienerBeruecksichtigt = true) ∨
      (a = .kindBeiAlleinerzieher ∧ u.alleinerzieherBeruecksichtigt = true) ∨
      (a = .kinderBeiKinderzuschlag ∧ u.kinderzuschlagBeruecksichtigt = true) ∨
      (a = .kinderBeiFamilienbonus ∧ u.familienbonusBeruecksichtigt = true) ∨
      (a = .pauschbetragUndKostenbeitraege ∧ u.pauschbetragAngefallen = true) ∨
      (a = .freibetragLautMitteilung ∧ u.freibetragMitteilung = true) := by
  cases a <;> simp [pflichtangaben]

/-- **Satz (immer drei Angaben):** Die Angaben `name`, `sozialversicherungsnummer` und `wohnsitz` stehen bei jedem Lohnkonto (die Angabe `sozialversicherungsnummer` steht bei nicht vergebener Nummer für das Geburtsdatum, Strich 10 Satz 2, `LohnkontoEinbehaltung.kennung`). -/
theorem pflichtangaben_immer (u : Umstaende) :
    Angabe.name ∈ pflichtangaben u ∧ Angabe.sozialversicherungsnummer ∈ pflichtangaben u ∧
    Angabe.wohnsitz ∈ pflichtangaben u := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [pflichtangaben_mem_gdw]

/-- **Satz (mehr Umstände, nie weniger Angaben):** Liegt bei `u'` jeder Umstand vor, der bei `u` vorliegt, steht jede Angabe von `u` auch bei `u'`. -/
theorem pflichtangaben_mono (u u' : Umstaende)
    (h1 : u.absetzbetragBeantragt = true → u'.absetzbetragBeantragt = true)
    (h2 : u.alleinverdienerBeruecksichtigt = true → u'.alleinverdienerBeruecksichtigt = true)
    (h3 : u.alleinerzieherBeruecksichtigt = true → u'.alleinerzieherBeruecksichtigt = true)
    (h4 : u.kinderzuschlagBeruecksichtigt = true → u'.kinderzuschlagBeruecksichtigt = true)
    (h5 : u.familienbonusBeruecksichtigt = true → u'.familienbonusBeruecksichtigt = true)
    (h6 : u.pauschbetragAngefallen = true → u'.pauschbetragAngefallen = true)
    (h7 : u.freibetragMitteilung = true → u'.freibetragMitteilung = true) (a : Angabe)
    (h : a ∈ pflichtangaben u) : a ∈ pflichtangaben u' := by
  rw [pflichtangaben_mem_gdw] at h ⊢
  grind

/-- **Satz (Zahl der Angaben):** Drei Angaben und eine je vorliegendem Umstand (ausgewiesen als Zählung). -/
theorem pflichtangaben_laenge (u : Umstaende) :
    (pflichtangaben u).length =
      3 + u.absetzbetragBeantragt.toNat + u.alleinverdienerBeruecksichtigt.toNat +
        u.alleinerzieherBeruecksichtigt.toNat + u.kinderzuschlagBeruecksichtigt.toNat +
        u.familienbonusBeruecksichtigt.toNat + u.pauschbetragAngefallen.toNat + u.freibetragMitteilung.toNat := by
  rcases u with ⟨a, b, c, d, e, f, g⟩
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases f <;> cases g <;> simp [pflichtangaben]

/-- **Satz (drei bis zehn Angaben):** Das Lohnkonto enthält mindestens drei und höchstens zehn Angaben. -/
theorem pflichtangaben_laenge_grenzen (u : Umstaende) : 3 ≤ (pflichtangaben u).length ∧ (pflichtangaben u).length ≤ 10 := by
  rw [pflichtangaben_laenge]
  have := Bool.toNat_le u.absetzbetragBeantragt
  have := Bool.toNat_le u.alleinverdienerBeruecksichtigt
  have := Bool.toNat_le u.alleinerzieherBeruecksichtigt
  have := Bool.toNat_le u.kinderzuschlagBeruecksichtigt
  have := Bool.toNat_le u.familienbonusBeruecksichtigt
  have := Bool.toNat_le u.pauschbetragAngefallen
  have := Bool.toNat_le u.freibetragMitteilung
  omega

/-- Beispiel zu `pflichtangaben_laenge`: kein Umstand drei Angaben, alle sieben zehn. -/
example :
    (pflichtangaben ⟨false, false, false, false, false, false, false⟩).length = 3 ∧
    (pflichtangaben ⟨true, true, true, true, true, true, true⟩).length = 10 := by decide

/-! ## Lohnzahlungszeitraum und Aufrollen (§ 77 Abs 1 bis 3) -/

/-- **Satz (Kalendertag genau dann; ausgewiesen):** Der Lohnzahlungszeitraum ist der Kalendertag genau dann, wenn die Beschäftigung im Monat beginnt oder endet oder ein Teil des Lohns ausgeschieden wird
    (auch bei durchgehender Beschäftigung; Lesart: Satz 2 und 3 gehen Satz 1 vor). -/
theorem lohnzahlungszeitraum_tag_gdw (d b t : Bool) :
    lohnzahlungszeitraum d b t = some .kalendertag ↔ (b = true ∨ t = true) := by
  cases d <;> cases b <;> cases t <;> simp [lohnzahlungszeitraum]

/-- **Satz (Kalendermonat genau dann; ausgewiesen):** Nur bei durchgehender Beschäftigung, die weder im Monat beginnt oder endet noch teilweise ausgeschieden wird. -/
theorem lohnzahlungszeitraum_monat_gdw (d b t : Bool) :
    lohnzahlungszeitraum d b t = some .kalendermonat ↔ (d = true ∧ b = false ∧ t = false) := by
  cases d <;> cases b <;> cases t <;> simp [lohnzahlungszeitraum]

/-- **Satz (sonst nichts geregelt; ausgewiesen):** Ohne durchgehende Beschäftigung, Beginn, Ende und Ausscheiden sagt § 77 Abs 1 nichts (`none`, nicht `kalendertag`). -/
theorem lohnzahlungszeitraum_none_gdw (d b t : Bool) :
    lohnzahlungszeitraum d b t = none ↔ (d = false ∧ b = false ∧ t = false) := by
  cases d <;> cases b <;> cases t <;> simp [lohnzahlungszeitraum]

/-- Beispiel zu den drei Sätzen: durchgehend: Monat; durchgehend, aber Ausscheiden eines Teils: Tag; weder noch: `none`. -/
example :
    lohnzahlungszeitraum true false false = some .kalendermonat ∧
    lohnzahlungszeitraum true false true = some .kalendertag ∧
    lohnzahlungszeitraum false false false = none := by decide

/-- **Satz (ausgewiesen, Entfaltung):** Berufsverbandsbeiträge sind bei einer Aufrollung genau dann berücksichtigbar (§ 77 Abs 3: ‚können‘), wenn alle vier Voraussetzungen vorliegen; fehlt eine, nie. -/
theorem berufsverband_gdw (a b c d : Bool) :
    berufsverbandBeruecksichtigbar a b c d = true ↔ (a = true ∧ b = true ∧ c = true ∧ d = true) := by
  simp [berufsverbandBeruecksichtigbar, and_assoc]

/-- **Satz (ausgewiesen, Entfaltung):** Das Aufrollen ist nur bei ausbezahltem Krankengeld außerhalb der Fälle des Abs 4a unzulässig. -/
theorem aufrollen_unzulaessig_gdw (k f : Bool) :
    aufrollenZulaessig k f = false ↔ (k = true ∧ f = false) := by
  cases k <;> cases f <;> simp [aufrollenZulaessig]

/-! ## Neuberechnung nach Abs 4 und Kontrollsechstel (§ 77 Abs 4, 4a) -/

/-- **Satz (Bemessungsgrundlage):** Die Bemessungsgrundlage nach Abs 4 ist nie höher als die sonstigen Bezüge, wächst mit ihnen, sinkt mit den Beiträgen und ist genau dann null, wenn die Beiträge die Bezüge
    erreichen; sind die Beiträge nicht höher als die Bezüge, werden sie genau abgezogen. -/
theorem bemessungAbs4_eigenschaften (s b : Nat) :
    bemessungAbs4Cent s b ≤ s ∧ (bemessungAbs4Cent s b = 0 ↔ s ≤ b) ∧ (b ≤ s → bemessungAbs4Cent s b + b = s) ∧
    (∀ s', s ≤ s' → bemessungAbs4Cent s b ≤ bemessungAbs4Cent s' b) ∧
    (∀ b', b ≤ b' → bemessungAbs4Cent s b' ≤ bemessungAbs4Cent s b) := by
  unfold bemessungAbs4Cent
  refine ⟨by omega, by omega, by omega, fun s' h => by omega, fun b' h => by omega⟩

/-- **Satz (genau wann das Modell eine Neuberechnung nach Abs 4 ausweist; `none` heißt ‚Abs 4 nennt keinen Betrag‘, nicht ‚unzulässig‘):** Das Modell liefert genau dann einen Betrag, wenn der Arbeitnehmer ständig von diesem Arbeitgeber bezieht und das Jahressechstel über der
    Freigrenze (2 615 Euro, 2027: 2 675 Euro) und höchstens bei 25 000 Euro liegt; die Bemessungsgrundlage ist dafür ohne Belang.
    Das Verbot des § 77 Abs 3 letzter Satz bei Krankengeld prüft diese Funktion nicht (dafür steht `aufrollenZulaessig`). -/
theorem neuberechnungAbs4_some_gdw (w : Werte) (st : Bool) (js bm : Nat) :
    (∃ v, neuberechnungAbs4Cent w st js bm = some v) ↔
      (st = true ∧ 100 * w.freigrenzeEuro < js ∧ js ≤ grenze25000Cent) := by
  unfold neuberechnungAbs4Cent
  by_cases h : (st = true ∧ 100 * w.freigrenzeEuro < js ∧ js ≤ grenze25000Cent)
  · simp [h.1, h.2.1, h.2.2]
  · have h' : ¬ (st && decide (100 * w.freigrenzeEuro < js) && decide (js ≤ grenze25000Cent)) = true := by
      simpa [Bool.and_eq_true, decide_eq_true_eq, and_assoc] using h
    simp only [h', ite_false, reduceCtorEq, exists_false, false_iff]
    exact h

/-- **Satz (Wert der Neuberechnung; ausgewiesen):** Ein vorhandenes Ergebnis ist die Steuer nach `Veranlagung.neuSteuerCent` auf die Bemessungsgrundlage. -/
theorem neuberechnungAbs4_wert (w : Werte) (st : Bool) (js bm v : Nat)
    (h : neuberechnungAbs4Cent w st js bm = some v) :
    v = AustrianLawLean.EStG.Veranlagung.neuSteuerCent w bm := by
  unfold neuberechnungAbs4Cent at h
  split at h
  · exact (Option.some.inj h).symm
  · exact absurd h (by simp)

/-- **Satz (Steuer steigt nie ab):** Eine höhere Bemessungsgrundlage ergibt nie eine niedrigere Steuer nach Abs 4 Satz 3. -/
theorem neuSteuerCent_mono (w : Werte) {x y : Nat} (h : x ≤ y) :
    AustrianLawLean.EStG.Veranlagung.neuSteuerCent w x ≤ AustrianLawLean.EStG.Veranlagung.neuSteuerCent w y := by
  unfold AustrianLawLean.EStG.Veranlagung.neuSteuerCent
  apply Nat.div_le_div_right
  have h1 := AustrianLawLean.EStG.Tarif.teil_monoton 62000 2500000 h
  have h2 : 3000 * (x - 100 * w.grenze30Euro) ≤ 3000 * (y - 100 * w.grenze30Euro) :=
    Nat.mul_le_mul_left _ (Nat.sub_le_sub_right h _)
  have h3 : 600 * AustrianLawLean.EStG.Tarif.teil x 62000 2500000 ≤ 600 * AustrianLawLean.EStG.Tarif.teil y 62000 2500000 :=
    Nat.mul_le_mul_left _ h1
  omega

/-- **Satz (bis 620 Euro keine Steuer):** Eine Bemessungsgrundlage bis 620 Euro (62 000 Cent) ergibt die Steuer null. -/
theorem neuSteuer_bis_620_null (w : Werte) {x : Nat} (h : x ≤ 62000) :
    AustrianLawLean.EStG.Veranlagung.neuSteuerCent w x = 0 := by
  unfold AustrianLawLean.EStG.Veranlagung.neuSteuerCent
  rw [AustrianLawLean.EStG.Tarif.teil_null _ h]
  omega

/-- **Satz (höchstens 6 vH):** Die Steuer ist nie höher als 6 vH der 620 Euro übersteigenden Bemessungsgrundlage (in Hundertstel Cent: `10000 * Steuer ≤ 600 * (x - 62000)`). -/
theorem neuSteuer_hoechstens_6 (w : Werte) (x : Nat) :
    10000 * AustrianLawLean.EStG.Veranlagung.neuSteuerCent w x ≤ 600 * (x - 62000) := by
  unfold AustrianLawLean.EStG.Veranlagung.neuSteuerCent AustrianLawLean.EStG.Tarif.teil
  have := Nat.div_mul_le_self (min (600 * (min x 2500000 - 62000)) (3000 * (x - 100 * w.grenze30Euro))) 10000
  have h2 : 600 * (min x 2500000 - 62000) ≤ 600 * (x - 62000) :=
    Nat.mul_le_mul_left _ (Nat.sub_le_sub_right (Nat.min_le_left _ _) _)
  have h3 := Nat.min_le_left (600 * (min x 2500000 - 62000)) (3000 * (x - 100 * w.grenze30Euro))
  omega

/-- **Satz (höchstens 30 vH des Teils über der Grenze):** Die Steuer ist nie höher als 30 vH der Bemessungsgrundlage über 2 490 Euro (2027: 2 547 Euro). -/
theorem neuSteuer_hoechstens_30 (w : Werte) (x : Nat) :
    10000 * AustrianLawLean.EStG.Veranlagung.neuSteuerCent w x ≤ 3000 * (x - 100 * w.grenze30Euro) := by
  unfold AustrianLawLean.EStG.Veranlagung.neuSteuerCent
  have := Nat.div_mul_le_self (min (600 * AustrianLawLean.EStG.Tarif.teil x 62000 2500000) (3000 * (x - 100 * w.grenze30Euro))) 10000
  have h3 := Nat.min_le_right (600 * AustrianLawLean.EStG.Tarif.teil x 62000 2500000) (3000 * (x - 100 * w.grenze30Euro))
  omega

/-- **Satz (höhere 30-vH-Grenze, nie höhere Steuer):** Liegt die Grenze der 30 vH höher (2 547 statt 2 490 Euro im Jahr 2027), ist die Steuer bei jeder Bemessungsgrundlage nie höher. -/
theorem neuSteuer_grenze30_anheben (w w' : Werte) (h : w.grenze30Euro ≤ w'.grenze30Euro) (x : Nat) :
    AustrianLawLean.EStG.Veranlagung.neuSteuerCent w' x ≤ AustrianLawLean.EStG.Veranlagung.neuSteuerCent w x := by
  unfold AustrianLawLean.EStG.Veranlagung.neuSteuerCent
  apply Nat.div_le_div_right
  have : 3000 * (x - 100 * w'.grenze30Euro) ≤ 3000 * (x - 100 * w.grenze30Euro) :=
    Nat.mul_le_mul_left _ (Nat.sub_le_sub_left (Nat.mul_le_mul_left _ h) _)
  omega

/-- Beispiel zu `neuSteuer_grenze30_anheben`: 2026 63 Euro, 2027 45,90 Euro auf 2 700 Euro Bemessungsgrundlage (die Steuer sinkt um 17,10 Euro). -/
example : AustrianLawLean.EStG.Veranlagung.neuSteuerCent Sonderzahlungen.werte2027 270000 <
    AustrianLawLean.EStG.Veranlagung.neuSteuerCent Sonderzahlungen.werte2026 270000 := by decide

/-- **Satz (höhere Freigrenze, seltener ein Betrag):** Liefert das Modell bei der höheren Freigrenze (2027) einen Betrag, liefert es bei der niedrigeren (2026) mit demselben Jahressechstel auch einen. -/
theorem neuberechnungAbs4_freigrenze_enger (w w' : Werte) (h : w.freigrenzeEuro ≤ w'.freigrenzeEuro) (st : Bool)
    (js bm bm' : Nat) (v' : Nat) (h' : neuberechnungAbs4Cent w' st js bm' = some v') :
    ∃ v, neuberechnungAbs4Cent w st js bm = some v := by
  have := (neuberechnungAbs4_some_gdw w' st js bm').1 ⟨v', h'⟩
  exact (neuberechnungAbs4_some_gdw w st js bm).2 ⟨this.1, by omega, this.2.2⟩

/-- Beispiel zu `neuberechnungAbs4_freigrenze_enger`: Bei einem Jahressechstel von 2 650 Euro rechnet 2026 neu (Freigrenze 2 615 Euro), 2027 nicht (2 675 Euro). -/
example :
    neuberechnungAbs4Cent Sonderzahlungen.werte2026 true 265000 260000 = some 3300 ∧
    neuberechnungAbs4Cent Sonderzahlungen.werte2027 true 265000 260000 = none := by decide

/-- **Satz (nur Jahr und Monat zählen; ausgewiesen):** Ob die Neuberechnung im Monat des letzten sonstigen Bezuges liegt, hängt nie vom Tag ab. -/
theorem neuberechnungImMonat_tagunabhaengig (n l : Datum) (t t' : Nat) :
    neuberechnungImMonat { n with tag := t } { l with tag := t' } = neuberechnungImMonat n l := rfl

/-- **Satz (außerhalb des Monats `none`):** Liegt die Neuberechnung nicht im Monat des letzten sonstigen Bezuges, sagt das Modell nichts (`none`), welche Werte auch eingehen. -/
theorem neuberechnungMitZeitpunkt_ausserhalb (w : Werte) (st : Bool) (js bm : Nat) (n l : Datum)
    (h : neuberechnungImMonat n l = false) : neuberechnungMitZeitpunktCent w st js bm n l = none := by
  simp [neuberechnungMitZeitpunktCent, h]

/-- **Satz (im Monat wie ohne Zeitpunkt):** Im Monat des letzten sonstigen Bezuges ist das Ergebnis das von `neuberechnungAbs4Cent`. -/
theorem neuberechnungMitZeitpunkt_im_monat (w : Werte) (st : Bool) (js bm : Nat) (n l : Datum)
    (h : neuberechnungImMonat n l = true) :
    neuberechnungMitZeitpunktCent w st js bm n l = neuberechnungAbs4Cent w st js bm := by
  simp [neuberechnungMitZeitpunktCent, h]

/-- **Satz (Kontrollsechstel, abgerundet):** Das sechsfache Kontrollsechstel ist nie höher als die laufenden Bezüge und um weniger als sechs Cent niedriger. -/
theorem kontrollsechstel_abrunden (b : Nat) :
    6 * kontrollsechstelCent b ≤ b ∧ b < 6 * kontrollsechstelCent b + 6 := by
  unfold kontrollsechstelCent
  omega

/-- **Satz (mehr laufende Bezüge, nie ein niedrigeres Kontrollsechstel; ausgewiesen).** -/
theorem kontrollsechstel_mono {b b' : Nat} (h : b ≤ b') : kontrollsechstelCent b ≤ kontrollsechstelCent b' := by
  unfold kontrollsechstelCent
  omega

/-- **Satz (keine Ausnahme genau dann):** `ausnahmeVorliegt` ist genau dann falsch, wenn kein einziger der zehn Fälle vorliegt (`keineAusnahme`). -/
theorem ausnahme_gdw_nicht_keine (a : Ausnahmen) : ausnahmeVorliegt a = false ↔ a = keineAusnahme := by
  rcases a with ⟨a1, a2, a3, a4, a5, a6, a7, a8, a9, a10⟩
  cases a1 <;> cases a2 <;> cases a3 <;> cases a4 <;> cases a5 <;> cases a6 <;> cases a7 <;> cases a8 <;>
    cases a9 <;> cases a10 <;> simp [ausnahmeVorliegt, keineAusnahme]

/-- **Satz (gleich viel versteuert wie das Kontrollsechstel: nichts zu tun; ausgewiesen).** -/
theorem aufrollung_gleich (k n : Nat) (a : Ausnahmen) : aufrollung k k n a = .keinePflichtNachAbs4a := by
  simp [aufrollung]

/-- **Satz (mehr versteuert als das Kontrollsechstel, Z 1; ausgewiesen):** Ohne Ausnahme ist der Überschuss nach Abs 10 aufzurollen, mit einer Ausnahme nichts. -/
theorem aufrollung_ueber (k f n : Nat) (a : Ausnahmen) (h : k < f) :
    aufrollung k f n a = if ausnahmeVorliegt a = true then .keinePflichtNachAbs4a else .nachAbs10 (f - k) := by
  simp [aufrollung, h]

/-- **Satz (weniger versteuert, Z 2; ausgewiesen):** Nach Abs 1 wird die Differenz aufgerollt, höchstens aber die Summe der nach Abs 10 besteuerten Bezüge (Lesart von ‚entsprechende sonstige Bezüge‘); ohne solche Bezüge
    nichts. -/
theorem aufrollung_unter (k f n : Nat) (a : Ausnahmen) (h : f < k) :
    aufrollung k f n a = if 0 < n then .nachAbs1 (min (k - f) n) else .keinePflichtNachAbs4a := by
  have h' : ¬ k < f := by omega
  simp [aufrollung, h', h]

/-- **Satz (die Ausnahmen der Z 1 spielen bei Z 2 keine Rolle; Lesart des Ausgangsmoduls, siehe dort ‚Spannungen‘):** Ist nicht mehr als das Kontrollsechstel versteuert, ist das Ergebnis für jede Wahl der Ausnahmen
    dasselbe. -/
theorem aufrollung_z2_ausnahmenfrei (k f n : Nat) (h : f ≤ k) (a a' : Ausnahmen) : aufrollung k f n a = aufrollung k f n a' := by
  have h' : ¬ k < f := by omega
  simp [aufrollung, h']

/-- **Satz (jede Ausnahme genügt, welche, ist gleich):** Liegt irgendeine der zehn Ausnahmen vor, ist das Ergebnis für jede Wahl solcher Ausnahmen dasselbe (allgemeine Fassung von `jede_ausnahme_genuegt`). -/
theorem aufrollung_jede_ausnahme_gleich (k f n : Nat) (a a' : Ausnahmen) (ha : ausnahmeVorliegt a = true)
    (ha' : ausnahmeVorliegt a' = true) : aufrollung k f n a = aufrollung k f n a' := by
  simp [aufrollung, ha, ha']

/-- **Satz (mit Ausnahme nie Aufrollen nach Abs 10):** Liegt eine Ausnahme vor, ist das Ergebnis nie `nachAbs10`. -/
theorem aufrollung_ausnahme_nie_abs10 (k f n b : Nat) (a : Ausnahmen) (ha : ausnahmeVorliegt a = true) :
    aufrollung k f n a ≠ .nachAbs10 b := by
  unfold aufrollung
  split
  · simp
  · split <;> simp

/-- **Satz (Aufrollen nach Abs 10, danach genau das Kontrollsechstel; ausgewiesen: Umstellung von `aufrollung`):** Ist das Ergebnis `nachAbs10 b`, dann ist `b` positiv, die festen Sätze wurden auf mehr als das Kontrollsechstel angewandt, keine Ausnahme
    liegt vor, und nach dem Aufrollen sind genau das Kontrollsechstel mit festen Sätzen versteuert (`f - b = k`). -/
theorem aufrollung_abs10_ergibt_kontrollsechstel (k f n b : Nat) (a : Ausnahmen)
    (h : aufrollung k f n a = .nachAbs10 b) : 0 < b ∧ k < f ∧ ausnahmeVorliegt a = false ∧ f - b = k := by
  unfold aufrollung at h
  split at h
  · rename_i hk
    split at h
    · cases h
    · rename_i hn
      simp at hn
      simp only [Aufrollung.nachAbs10.injEq] at h
      subst h
      exact ⟨by omega, hk, hn, by omega⟩
  · split at h <;> cases h

/-- Beispiel zu den Sätzen: Kontrollsechstel 1 000 Euro, 1 500 Euro fest versteuert: 500 Euro nach Abs 10 (Rest 1 000 Euro); 700 Euro fest versteuert und 400 Euro Abs-10-Bezüge: 300 Euro nach Abs 1. -/
example :
    aufrollung 100000 150000 0 keineAusnahme = .nachAbs10 50000 ∧
    aufrollung 100000 70000 40000 keineAusnahme = .nachAbs1 30000 ∧
    aufrollung 100000 70000 0 keineAusnahme = .keinePflichtNachAbs4a := by decide

/-! ## Bezüge für das Vorjahr (§ 77 Abs 5) -/

/-- **Satz (geregelt nur bis 15. Februar des Folgejahres; ausgewiesen):** `nichtGeregelt` ist das Ergebnis genau dann, wenn die Auszahlung nicht im Folgejahr oder nach dem 15. Februar liegt. -/
theorem vorjahresbezug_nicht_geregelt_gdw (y : Nat) (d : Datum) (b : Bool) :
    vorjahresbezug y d b = .nichtGeregelt ↔ ¬ (d.jahr = y + 1 ∧ Datum.le d ⟨y + 1, 2, 15⟩ = true) := by
  unfold vorjahresbezug
  by_cases h : d.jahr = y + 1 ∧ Datum.le d ⟨y + 1, 2, 15⟩ = true
  · simp [h]
    cases b <;> simp
  · simp [h]

/-- **Satz (Jänner und Februar bis zum 15., jeder Tag):** Für einen Monat ab 1 des Folgejahres ist der Bezug genau dann geregelt, wenn der Monat Jänner ist oder Februar mit einem Tag höchstens 15. -/
theorem vorjahresbezug_jaenner_februar (y : Nat) (d : Datum) (b : Bool) (hj : d.jahr = y + 1) (hm : 1 ≤ d.monat) :
    vorjahresbezug y d b ≠ .nichtGeregelt ↔ (d.monat = 1 ∨ (d.monat = 2 ∧ d.tag ≤ 15)) := by
  rw [Ne, vorjahresbezug_nicht_geregelt_gdw]
  simp only [Datum.le, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq, Decidable.not_not]
  omega

/-- **Satz (in der Frist entscheidet nur das Aufrollen):** Im geregelten Zeitraum ist das Ergebnis genau dann `aufrollenDesVorjahres`, wenn aufgerollt wird, sonst `dezemberVorjahr`. -/
theorem vorjahresbezug_aufgerollt_gdw (y : Nat) (d : Datum) (b : Bool) (h : vorjahresbezug y d b ≠ .nichtGeregelt) :
    vorjahresbezug y d b = .aufrollenDesVorjahres ↔ b = true := by
  unfold vorjahresbezug at *
  split at h <;> cases b <;> simp_all

/-- **Satz (nach der Frist und in jedem anderen Jahr unabhängig vom Aufrollen):** Liegt die Auszahlung nicht im geregelten Zeitraum, ist das Ergebnis für jede Wahl von `aufgerollt` `nichtGeregelt`. -/
theorem vorjahresbezug_nach_frist_unabhaengig (y : Nat) (d : Datum) (h : ¬ (d.jahr = y + 1 ∧ Datum.le d ⟨y + 1, 2, 15⟩ = true))
    (b : Bool) : vorjahresbezug y d b = .nichtGeregelt :=
  (vorjahresbezug_nicht_geregelt_gdw y d b).2 h

/-- Beispiel zu den Sätzen: Auszahlung am 15. Februar 2027 für 2026: geregelt, am 16. Februar nicht. -/
example :
    vorjahresbezug 2026 ⟨2027, 2, 15⟩ true = .aufrollenDesVorjahres ∧
    vorjahresbezug 2026 ⟨2027, 2, 15⟩ false = .dezemberVorjahr ∧
    vorjahresbezug 2026 ⟨2027, 2, 16⟩ true = .nichtGeregelt ∧
    vorjahresbezug 2026 ⟨2027, 2, 16⟩ false = .nichtGeregelt := by decide

/-! ## Einbehaltung (§ 78) -/

/-- **Satz (nie `nein`):** Das Modell antwortet bei keiner Zahlungsart und keiner Wertung `nein`: Schweigen des Textes ist nicht ‚nein‘. -/
theorem einbehaltung_nie_nein (z : Zahlungsart) (w : Wertung) : einbehaltungErforderlich z w ≠ .nein := by
  cases z <;> simp [einbehaltungErforderlich] <;> split <;> simp

/-- **Satz (`ja` genau wann; ausgewiesen):** Bei Lohn, Vorschuss, vorläufiger Zahlung und Krankenversorgung immer, bei einer Vergütung Dritter nur mit Wissen oder Wissenmüssen (`ja`), bei anderen Zahlungen nie. -/
theorem einbehaltung_ja_gdw (z : Zahlungsart) (w : Wertung) :
    einbehaltungErforderlich z w = .ja ↔
      (z = .lohn ∨ z = .vorschussOderAbschlag ∨ z = .vorlaeufigeZahlung ∨ z = .krankenversorgung) ∨
      (z = .drittvergtuetung ∧ w = .ja) := by
  cases z <;> simp [einbehaltungErforderlich]

/-- **Satz (Vergütung Dritter ohne `ja` beim Wissen: `offen`):** Steht nicht fest (`w ≠ .ja`), dass der Arbeitgeber es weiß oder wissen muss, bleibt das Ergebnis `offen`, auch bei `nein`.
    Der Text sagt zur Vergütung eines Dritten ohne dieses Wissen nichts (‚auch … wenn‘ nennt eine hinreichende Bedingung); das Modell gibt `offen`, nicht `nein` (Umkehrschluss vermieden). Ausgewiesen (Entfaltung). -/
theorem einbehaltung_dritter_ohne_wissen_offen (w : Wertung) (h : w ≠ .ja) :
    einbehaltungErforderlich .drittvergtuetung w = .offen := by
  simp [einbehaltungErforderlich, h]

/-- **Satz (Verfeinerung):** Wird eine offene Wertung entschieden, ändert sich das Ergebnis höchstens von `offen` auf `ja`; ein bereits feststehendes Ergebnis bleibt. -/
theorem einbehaltung_monoton (z : Zahlungsart) {w w' : Wertung} (h : Wertung.Verfeinert w w') :
    Wertung.Verfeinert (einbehaltungErforderlich z w) (einbehaltungErforderlich z w') := by
  cases z <;> simp only [einbehaltungErforderlich] <;> first | exact Or.inr rfl | skip
  rcases h with rfl | rfl
  · exact Or.inl (by simp)
  · exact Or.inr rfl

/-- **Satz (genau wann bei der Lohnabrechnung einbehalten werden darf; ausgewiesen):** Bei regelmäßigen Abschlagszahlungen, ohne Anordnung des Finanzamts und mit einer Abrechnung bis zum 15. des Folgemonats. -/
theorem einbehaltungszeitpunkt_gdw (j m : Nat) (r : Bool) (a : Datum) (f : Bool) :
    einbehaltungszeitpunkt j m r a f = .beiLohnabrechnungErlaubt ↔
      (r = true ∧ f = false ∧ Datum.le a ⟨j + m / 12, m % 12 + 1, 15⟩ = true) := by
  unfold einbehaltungszeitpunkt
  cases r <;> cases f <;> simp

/-- **Satz (das Finanzamt geht vor):** Ordnet das Finanzamt es an, wird bei jeder Zahlung einbehalten, wie auch die Abrechnung liegt. -/
theorem einbehaltungszeitpunkt_finanzamt (j m : Nat) (r : Bool) (a : Datum) :
    einbehaltungszeitpunkt j m r a true = .beiJederZahlung := by
  simp [einbehaltungszeitpunkt]

/-- **Satz (eine frühere Abrechnung schadet nie):** Ist der spätere Abrechnungstag recht, ist es der frühere auch. -/
theorem einbehaltungszeitpunkt_mono (j m : Nat) (r : Bool) (a a' : Datum) (f : Bool) (hle : Datum.le a' a = true)
    (h : einbehaltungszeitpunkt j m r a f = .beiLohnabrechnungErlaubt) :
    einbehaltungszeitpunkt j m r a' f = .beiLohnabrechnungErlaubt := by
  rw [einbehaltungszeitpunkt_gdw] at h ⊢
  refine ⟨h.1, h.2.1, ?_⟩
  have h3 := h.2.2
  simp only [Datum.le, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at hle h3 ⊢
  omega

/-- **Satz (dieselbe Frist wie beim Lohnkonto):** Für Abschlagszahler ohne Anordnung ist die Abrechnung genau dann rechtzeitig, wenn sie nicht nach dem Tag liegt, bis zu dem nach § 76 Abs 1 Satz 1 das Lohnkonto
    für ein Dienstverhältnis zu führen ist, das im selben Monat beginnt (jeweils der 15. des Folgemonats; Konsistenz zweier Regeln des Moduls). -/
theorem einbehaltungszeitpunkt_wie_lohnkonto (j m t : Nat) (a : Datum) :
    einbehaltungszeitpunkt j m true a false = .beiLohnabrechnungErlaubt ↔
      lohnkontoRechtzeitig ⟨j, m, t⟩ a = true := by
  rw [einbehaltungszeitpunkt_gdw]
  simp [lohnkontoRechtzeitig, lohnkontoSpaetestensAb]

/-- **Satz (Grenze am 15., Monate 1 bis 12):** Für einen Abrechnungstag in einem Monat 1 bis 12: Die Abrechnung im Folgemonat ist genau am 15. oder früher recht, am 16. nicht; in einem späteren Monat nie, in einem früheren immer (für jeden Monat `m` und jedes Jahr `j`: die Frist ist der 15. des Folgemonats, bei `m = 12` der 15. Jänner des Folgejahres). -/
theorem einbehaltungszeitpunkt_15 (j m : Nat) (a : Datum) (ha1 : 1 ≤ a.monat) (ha2 : a.monat ≤ 12) :
    einbehaltungszeitpunkt j m true a false = .beiLohnabrechnungErlaubt ↔
      (12 * a.jahr + a.monat < 12 * j + m + 1 ∨ (12 * a.jahr + a.monat = 12 * j + m + 1 ∧ a.tag ≤ 15)) := by
  rw [einbehaltungszeitpunkt_gdw]
  simp only [Datum.le, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq]
  simp only [true_and]
  omega

/-- **Beispiel (Grenze des Modells, kein Satz über das Gesetz):** Der 15. November 2026 ist ein Sonntag. Die Abrechnung am Montag, dem 16. November 2026, für Oktober gilt im Modell als zu spät,
    weil hier ohne Verschiebung gerechnet ist; nach § 108 Abs 3 BAO ist der 16. noch rechtzeitig. -/
theorem einbehaltungszeitpunkt_15_sonntag :
    Datum.wochentag ⟨2026, 11, 15⟩ = 6 ∧ Datum.wochentag ⟨2026, 11, 16⟩ = 0 ∧
    einbehaltungszeitpunkt 2026 10 true ⟨2026, 11, 16⟩ false = .beiJederZahlung := by
  decide +kernel

/-- **Satz (Mittelmangel, Bemessung):** Die Lohnsteuer wird nie von mehr als dem vereinbarten und nie von mehr als dem verfügbaren Betrag berechnet; reichen die Mittel, vom vereinbarten. -/
theorem bemessungsbetrag_hoechstens (v m : Nat) :
    bemessungsbetragCent v m ≤ v ∧ bemessungsbetragCent v m ≤ m ∧ (v ≤ m → bemessungsbetragCent v m = v) := by
  unfold bemessungsbetragCent
  omega

/-- **Satz (die Steuer ist bei Mittelmangel nie höher):** Für jede nicht fallende Steuerfunktion `f` ist die Steuer vom tatsächlich ausgezahlten Betrag nie höher als vom vereinbarten
    (die Lohnsteuer selbst, § 66, ist nicht Teil dieses Moduls). -/
theorem bemessungsbetrag_steuer_nie_hoeher (f : Nat → Nat) (hf : ∀ x y, x ≤ y → f x ≤ f y) (v m : Nat) :
    f (bemessungsbetragCent v m) ≤ f v :=
  hf _ _ (bemessungsbetrag_hoechstens v m).1

/-- Beispiel zu `bemessungsbetrag_steuer_nie_hoeher`: Die Voraussetzung erfüllt eine echte Steuerfunktion des Projekts, der Einkommensteil über 620 Euro (`Tarif.teil`, nicht fallend nach `Tarif.teil_monoton`):
    bei vereinbarten 3 000 Euro und verfügbaren 2 000 Euro ist dieser Teil nicht höher als bei 3 000 Euro. -/
example : AustrianLawLean.EStG.Tarif.teil (bemessungsbetragCent 300000 200000) 62000 2500000 ≤
    AustrianLawLean.EStG.Tarif.teil 300000 62000 2500000 :=
  bemessungsbetrag_steuer_nie_hoeher (fun x => AustrianLawLean.EStG.Tarif.teil x 62000 2500000)
    (fun _ _ h => AustrianLawLean.EStG.Tarif.teil_monoton 62000 2500000 h) 300000 200000

/-- **Satz (Fehlbetrag):** Der Fehlbetrag ist genau dann null, wenn der Barlohn die Lohnsteuer deckt; sonst fehlt genau die Differenz. -/
theorem fehlbetrag_eigenschaften (l b : Nat) :
    (fehlbetragCent l b = 0 ↔ l ≤ b) ∧ (b ≤ l → fehlbetragCent l b + b = l) := by
  unfold fehlbetragCent
  omega

/-- **Satz (Rückbehalt höchstens der Fehlbetrag):** Der zurückzubehaltende Teil ist nie höher als der Fehlbetrag und null, wenn der Arbeitnehmer mindestens den Fehlbetrag zahlt. -/
theorem zurueckzubehalten_hoechstens (f g : Nat) :
    zurueckzubehaltenCent f g ≤ f ∧ (zurueckzubehaltenCent f g = 0 ↔ f ≤ g) := by
  unfold zurueckzubehaltenCent
  omega

/-- **Satz (ausgewiesen, folgt aus der Definition):** Barlohn, Zahlung des Arbeitnehmers und der als Rest des Fehlbetrags definierte Rückbehalt ergeben mindestens die Lohnsteuer. Ob der Arbeitslohn für den
    Rückbehalt reicht und ob der Arbeitgeber zurückbehält, sagt der Satz nicht (§ 78 Abs 4 Satz 2 ist eine Pflicht, keine Gewähr). -/
theorem lohnsteuer_gedeckt (l b g : Nat) :
    l ≤ b + g + zurueckzubehaltenCent (fehlbetragCent l b) g := by
  unfold zurueckzubehaltenCent fehlbetragCent
  omega

/-- **Satz (genau gedeckt, wenn):** Die drei Beträge ergeben genau die Lohnsteuer, wenn der Barlohn sie nicht übersteigt und der Arbeitnehmer nicht mehr zahlt als den Fehlbetrag; sonst wird mehr
    als die Lohnsteuer gedeckt (die Summe überschreitet sie). -/
theorem lohnsteuer_genau_gedeckt_gdw (l b g : Nat) :
    b + g + zurueckzubehaltenCent (fehlbetragCent l b) g = l ↔ (b ≤ l ∧ g ≤ l - b) := by
  unfold zurueckzubehaltenCent fehlbetragCent
  omega

/-- Beispiel: Lohnsteuer 500 Euro, Barlohn 300 Euro, der Arbeitnehmer zahlt 120 Euro: 80 Euro werden zurückbehalten, zusammen genau 500 Euro. -/
example : 30000 + 12000 + zurueckzubehaltenCent (fehlbetragCent 50000 30000) 12000 = 50000 := by decide

/-! ## Abrechnung (§ 78 Abs 5) -/

/-- **Satz (Pflichtangaben):** Die Abrechnung verlangt sieben verschiedene Angaben. -/
theorem abrechnungPflicht_sieben : abrechnungPflicht.length = 7 ∧ abrechnungPflicht.Nodup := by decide

/-- **Satz (ausgewiesen, Entfaltung):** Vollständig ist die Abrechnung genau dann, wenn jede Pflichtangabe enthalten ist. -/
theorem abrechnungVollstaendig_gdw (l : List Abrechnungsangabe) :
    abrechnungVollstaendig l = true ↔ ∀ a ∈ abrechnungPflicht, a ∈ l := by
  simp [abrechnungVollstaendig, List.all_eq_true]

/-- **Satz (mehr Angaben schaden nie):** Ist eine Abrechnung vollständig, bleibt sie es, wenn weitere Angaben dazukommen. -/
theorem abrechnung_mono (l l' : List Abrechnungsangabe) (h : ∀ a ∈ l, a ∈ l') (hv : abrechnungVollstaendig l = true) :
    abrechnungVollstaendig l' = true := by
  rw [abrechnungVollstaendig_gdw] at hv ⊢
  exact fun a ha => h a (hv a ha)

/-- **Satz (Zusatzangaben):** Zu den Pflichtangaben beliebig viele weitere Angaben ändern nichts an der Vollständigkeit. -/
theorem abrechnung_zusatz_schadet_nie (l : List Abrechnungsangabe) :
    abrechnungVollstaendig (abrechnungPflicht ++ l) = true :=
  (abrechnungVollstaendig_gdw _).2 fun _ ha => List.mem_append_left _ ha

/-- **Satz (jede einzelne Angabe zählt):** Fehlt von den sieben Pflichtangaben eine (jede mögliche Angabe ist eine Pflichtangabe), ist die Abrechnung unvollständig. -/
theorem abrechnung_fehlt_eine (a : Abrechnungsangabe) :
    abrechnungVollstaendig (abrechnungPflicht.erase a) = false := by
  cases a <;> decide

/-- **Satz (spätestens mit der Lohnzahlung, ausgewiesen):** Die Abrechnung ist rechtzeitig genau dann, wenn sie nicht nach der Lohnzahlung liegt; mit der Lohnzahlung am selben Tag genügt es, und
    eine spätere Lohnzahlung macht keine rechtzeitige Abrechnung zu spät. -/
theorem abrechnungRechtzeitig_refl_mono (l a l' : Datum) :
    (abrechnungRechtzeitig l l = true) ∧ (abrechnungRechtzeitig l a = true → Datum.le l l' = true →
      abrechnungRechtzeitig l' a = true) := by
  refine ⟨?_, ?_⟩
  · simp [abrechnungRechtzeitig, Datum.le]
  · simp only [abrechnungRechtzeitig, Datum.le, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq]
    omega

end AustrianLawLean.EStG.LohnkontoEinbehaltung
