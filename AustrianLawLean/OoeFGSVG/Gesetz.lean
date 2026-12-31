import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Oö. Finanzgebarungs- und Spekulationsverbotsgesetz (§§ 4 bis 13, Oberösterreich, Gesetzesnummer 20000783)

Fassung: RIS, Landesrecht Oberösterreich, geltende Fassung am 31. Dezember 2026, Oö. Finanzgebarungs- und Spekulationsverbotsgesetz (Gesetzesnummer `20000783`), Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Dazu die Oö. Bundesschatz-Veranlagungsverordnung (Gesetzesnummer `20001389`), § 1 (`LOO40026854`), in Kraft seit 12. Mai 2026. Fassung: § 4 (`LOO40015273`), § 5 (`LOO40015274`), § 6 (`LOO40026857`), § 8 (`LOO40015277`), § 13 (`LOO40015282`). Die Fassung von § 6 gilt seit 12. Mai 2026; sie ändert den Wortlaut des Abs 1 nicht, fügt aber eine Anmerkung zur Bundesschatz-Veranlagungsverordnung (LGBl. Nr. 38/2026) hinzu. Die Fassung vom 1. August 2014 hat dieselbe Liste (RIS-Abfrage mit Stand 1. Jänner 2026). 
Zitate (Wortlaut, gekürzt):
* **§ 4 Abs 1 Oö:** „Darlehen bzw. Kredite dürfen nur aufgenommen werden, wenn sie auf Euro lauten. Dasselbe gilt für den Abschluss von Leasinggeschäften.“
* **§ 6 Abs 1 Oö:** „Folgende Veranlagungen sind zulässig: 1. Spareinlagen, Sichteinlagen und Termineinlagen in Euro; …“
* **§ 1 Oö. Bundesschatz-Veranlagungsverordnung:** „Über § 6 Abs. 1 Oö. FGSVG hinaus sind Veranlagungen direkt bei der Republik Österreich, vertreten durch die Österreichische Bundesfinanzierungsagentur, in Form von Bundesschatzscheinen zulässig.“
* **§ 8 Abs 2 Oö:** „Rechtsträger – mit Ausnahme des Landes – sind von der Verpflichtung nach Abs. 1 ausgenommen, wenn …“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 30. 12. 2026 im RIS (Judikatur, Rechtssätze und Entscheidungstexte; Justiz, Vwgh, Lvwg, Vfgh): keine Treffer für ‚Spekulationsverbot‘ und ‚Finanzgebarung‘. Die Nachtabfrage zum Gesetzestitel ergab ebenfalls keinen Rechtssatz. Eine Rechtsprechung zu den Landesnormen ist damit nicht bekannt; Befunde zu den Lesarten sind Modelle, keine Auslegung durch ein Gericht.

## Geltungsbeginn

Das Gesetz gilt seit dem Monatsersten nach der Kundmachung im Landesgesetzblatt (§ 14 Abs 1, 2014). Die Übergangsbestimmung des § 13 ist mit dem 31. Dezember 2017 verstrichen.
Seit 12. Mai 2026 lässt die Bundesschatz-Veranlagungsverordnung Bundesschatzscheine zu (§ 2: mit Ablauf des Tages der Kundmachung in Kraft);
der Wortlaut des § 6 Abs 1 ist unverändert. Die Funktionen ohne Datum gelten für Geschäfte ab Inkrafttreten des Gesetzes.

## Befunde

* **§ 4 Abs 1 und 3 (Euro):** Ein Darlehen, ein Kredit, ein Leasinggeschäft, eine Anleihe oder eine sonstige Fremdfinanzierung, die nicht auf Euro lautet, steht entgegen (`waehrungSteht`).
* **§ 4 Abs 2 zweiter Satz (kein Veranlagungszweck):** Eine Aufnahme zum Zweck der Veranlagung steht entgegen, ohne Ausnahme (`darlehenZweckSteht`).
* **§ 5 (Derivate):** Absicherung, Verbundenheit, Nominale je Zeitpunkt und Laufzeitende (`derivatSteht`).
* **§ 6 Abs 1 (Veranlagungen):** Die Liste nennt Euro bei Einlagen (Z 1), Anleihen und Pfandbriefe (Z 2) und Euro-Fonds (Z 3); Z 4 (Darlehen an Gebietskörperschaften zu Veranlagungszwecken) hat keine Währungsangabe (`veranlagungSteht`).
* **§ 8 Abs 2 (Vier-Augen):** Das Land ist nie ausgenommen. Andere Rechtsträger sind nur ausgenommen, wenn sie zu wenig Personen haben, die Anstellung unverhältnismäßig wäre und das Geschäft eine Einlage nach § 6 Abs 1 Z 1 ist oder durch ein Gutachten gedeckt ist (auch eine Fremdfinanzierung); schließt der Rechtsträger daneben andere Geschäfte ohne Gutachten ab, ist es offen (`vierAugenAusnahme`). Abs 1 verlangt nur, dass zwei geeignete Personen eingebunden sind.
* **§ 13 (Übergang):** Wie in Vorarlberg: nach dem 31. Dezember 2017 nur mit einem späteren Endtermin nach Abs 2 (`uebergangRollierung`).

## Annahmen

* Die Funktionen zu Veranlagungen und zum Veranlagungszweck gelten nur für Veranlagungen im Sinn des Gesetzes: Strategische Unternehmensbeteiligungen aus wirtschafts-, struktur- oder realwirtschaftlichen Gründen sind keine (§ 2 Abs 1 Z 3 lit c und f).
* Die Tatsachen (Währung, Nominale, Anleihenanteile, Gutachten, Prüferzahl, Zweck) sind Eingaben. Wertungen (gutes Rating, Bonität, Verhältnismäßigkeit, Zustimmung, Verordnung, Gutachten) sind `Wertung`, Voreinstellung nur `offen`.
* Lesart zu § 6: Abs 2 („weitere Veranlagungsformen … für zulässig erklären“) setzt voraus, dass eine Form außerhalb der Liste eine Verordnung braucht (`andere`).
* Lesart zu § 8 Abs 2: Anders als in Vorarlberg fehlt das Wort ‚nur‘. Ein Geschäft, das selbst unter Z 1 oder 2 fällt, neben anderen, die es nicht tun, ist `offen`.
* Lesart zu § 5 Abs 3: Nur das Laufzeitende wird verglichen.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 6 Abs 1 („Folgende Veranlagungen sind zulässig“) sagt nicht ausdrücklich, dass die Liste abschließt (siehe Annahmen).
* § 8 Abs 2: ob die Ausnahme entfällt, wenn der Rechtsträger auch andere Geschäfte abschließt (siehe Annahmen).
* § 6 Abs 1 Z 4: Ein Darlehen ist nach § 2 Abs 1 Z 3 keine Veranlagung in der dort genannten Aufzählung; der Wortlaut nennt es nur als Veranlagungsform in § 6 selbst.
* § 8 Abs 4 (Trennung von Abschluss und Abwicklung, „sollten“): eine Sollvorschrift ohne Rechtsfolge im Gesetz; sie begründet kein `nein`.

## Nicht modelliert

* § 1 (Gegenstand; Mindeststandards, Abs 2: weitergehende landesrechtliche Regelungen gelten): Wertung ohne Rechtsfolge im Modell.
* § 2 (Begriffe; Veranlagung Z 3 lit a bis f; Verordnung nach Abs 2): Die Form der Veranlagung ist Eingabe.
* § 3 (Spekulationsverbot, Grundsatz): Grundsatz ohne Rechenregel.
* § 7 (Qualifikation): Wertung, kein Katalog.
* § 8 Abs 3 (Gutachten: befugte Einrichtung, keine gesellschaftsrechtliche Verbindung): Das Gutachten ist Eingabe.
* § 9 (Strategische Planung), § 10 (Verordnungsermächtigung), § 11 (eigener Wirkungsbereich), § 12 (ausgegliederte Rechtsträger, „sicherzustellen“), § 14 (Inkrafttreten): Pflichten ohne Fristen des Modells.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 4, 5, 6, 8, 13 Oö. Finanzgebarungs- und Spekulationsverbotsgesetz (20000783) | `waehrungSteht`, `derivatSteht`, `veranlagungSteht`, `vierAugenAusnahme`, `uebergangRollierung`

namespace AustrianLawLean.OoeFGSVG.Gesetz

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-- § 14 Abs 1: Monatserster nach der Kundmachung (RIS: 1. August 2014). -/
def inkraft : Datum := { jahr := 2014, monat := 8, tag := 1 }

/-! ## § 4: Fremdfinanzierung -/

/-- § 4 Abs 1 und Abs 3 Oö: Darlehen, Kredite, Leasinggeschäfte, Anleihen und sonstige Formen der Fremdfinanzierung nur in Euro. Das `ja` sagt nur, dass die Vorschrift nicht entgegensteht.
@key 20000783/p4/abs1
@key 20000783/p4/abs3 -/
def waehrungSteht (euro : Bool) : Wertung := ofBool euro

/-- § 4 Abs 2 zweiter Satz Oö: Keine Aufnahme zum Zweck der Veranlagung, ohne Ausnahme.
@key 20000783/p4/abs2 -/
def darlehenZweckSteht (zumZweckVeranlagung : Bool) : Wertung := ofBool (!zumZweckVeranlagung)

theorem ooefgsvg_darlehen_zweck_nein : darlehenZweckSteht true = nein := rfl

/-- § 4 Abs 2 erster Satz Oö („unbeschadet des § 5“): keine derivative Komponente im Darlehen, außer nach § 5 (Lesart wie in Kärnten). -/
def darlehenDerivatSteht (derivativ : Bool) (nachPara5 : Wertung) : Wertung :=
  if derivativ then nachPara5 else ja

theorem ooefgsvg_darlehen_derivat_beispiel :
    darlehenDerivatSteht true nein = nein ∧ darlehenDerivatSteht true ja = ja ∧ darlehenDerivatSteht false nein = ja := by
  decide

/-! ## § 5: Derivative Finanzgeschäfte -/

/-- Tatsachen eines derivativen Finanzgeschäfts (§ 5 Abs 1 bis 3 Oö). Jedes Feld ist Pflicht. -/
structure Derivat where
  /-- Absicherungsgeschäft im Rahmen der Fremdfinanzierung (Abs 1). -/
  imRahmenFremdfinanzierung : Bool
  /-- Begrenzung von Zinsänderungs- oder anderen Marktrisiken eines Grundgeschäfts (Abs 1; Wertung). -/
  begrenztRisiko : Wertung
  /-- Verbunden mit dem Grundgeschäft (Abs 2 Satz 1). -/
  mitGrundgeschaeftVerbunden : Bool
  /-- Paare (Derivat, Grundgeschäft) in Cent je Zeitpunkt der Laufzeit (Abs 2 Satz 2). -/
  nominale : List (Nat × Nat)
  /-- Ende der Laufzeit des Derivats (Abs 3). -/
  derivatEnde : Datum
  /-- Ende der Laufzeit des Grundgeschäfts (Abs 3). -/
  grundgeschaeftEnde : Datum

/-- § 5 Abs 2 Satz 2 Oö: zu keinem Zeitpunkt ein höherer Nominalbetrag. -/
def nominalNichtHoeher (paare : List (Nat × Nat)) : Bool :=
  paare.all (fun p => decide (p.1 ≤ p.2))

/-- § 5 Abs 2 Satz 2 als Ergebnis: Eine leere Liste von Zeitpunkten belegt nichts (`offen`). -/
def nominalSteht (paare : List (Nat × Nat)) : Wertung :=
  if paare.isEmpty then offen else ofBool (nominalNichtHoeher paare)

/-- § 5 Abs 1 bis 3 Oö: steht nicht entgegen, wenn alle Voraussetzungen erfüllt sind. Lesart: Nur das Laufzeitende wird verglichen.
@key 20000783/p5/abs1
@key 20000783/p5/abs2
@key 20000783/p5/abs3 -/
def derivatSteht (d : Derivat) : Wertung :=
  und (ofBool d.imRahmenFremdfinanzierung)
    (und d.begrenztRisiko
      (und (ofBool d.mitGrundgeschaeftVerbunden)
        (und (nominalSteht d.nominale)
          (ofBool (Datum.le d.derivatEnde d.grundgeschaeftEnde)))))

/-- **Befund (§ 5 Abs 1):** Ohne Absicherung im Rahmen der Fremdfinanzierung steht das Derivat entgegen. -/
theorem ooefgsvg_derivat_ohne_fremdfinanzierung_steht_entgegen (d : Derivat) (h : d.imRahmenFremdfinanzierung = false) :
    derivatSteht d = nein := by
  unfold derivatSteht
  rw [h]
  rfl

/-- Nicht-Leerheit: Ein Zinsswap mit gleichen Nominalen zu jedem Zeitpunkt und gleichem Laufzeitende steht nicht entgegen; mit Nominale 101 gegen 100 steht er entgegen. -/
def beispielSwap : Derivat :=
  { imRahmenFremdfinanzierung := true, begrenztRisiko := ja, mitGrundgeschaeftVerbunden := true,
    nominale := [(100, 100), (80, 100)], derivatEnde := { jahr := 2030, monat := 6, tag := 30 },
    grundgeschaeftEnde := { jahr := 2030, monat := 6, tag := 30 } }

theorem ooefgsvg_beispiel_swap_steht_nicht_entgegen : derivatSteht beispielSwap = ja := by decide

theorem ooefgsvg_beispiel_swap_ueber_nominal :
    derivatSteht { beispielSwap with nominale := [(100, 100), (101, 100)] } = nein := by decide

theorem ooefgsvg_beispiel_swap_ohne_zeitpunkte : derivatSteht { beispielSwap with nominale := [] } = offen := by decide

/-! ## § 6: Veranlagungen -/

/-- Die Formen des § 6 Abs 1 Oö (Z 1 bis 4) und die übrigen Formen. -/
inductive Veranlagung where
  /-- Spar-, Sicht- und Termineinlagen in Euro (Z 1). -/
  | einlagen
  /-- Anleihen und Pfandbriefe, in Euro, von Emittenten mit mindestens einem guten Rating (Z 2). -/
  | anleihePfandbrief
  /-- Euro-Geldmarktfonds und Euro-Rentenfonds ohne Währungsrisiko (Z 3). -/
  | euroFonds
  /-- Darlehensgewährungen an Gebietskörperschaften zu Veranlagungszwecken (Z 4). -/
  | darlehenGebietskoerperschaft
  /-- Bundesschatzscheine bei der Republik (Bundesschatz-Veranlagungsverordnung, LGBl. Nr. 38/2026). -/
  | bundesschatz
  /-- Jede andere Form: nur mit einer Verordnung nach Abs 2. -/
  | andere
  deriving DecidableEq, Repr

/-- Tatsachen und Wertungen zu einer Veranlagung (alle Felder Pflicht). -/
structure VeranlagungsFakten where
  /-- Lautet auf Euro. -/
  euro : Bool
  /-- Gutes Rating oder entsprechende Bonität (Wertung). -/
  gutesRating : Wertung
  /-- Ohne Währungsrisiko. -/
  ohneWaehrungsrisiko : Bool
  /-- Empfänger des Darlehens ist eine Gebietskörperschaft (Z 4). -/
  gebietskoerperschaft : Bool

/-- § 6 Abs 1 Z 1 bis 4 Oö und § 1 Bundesschatz-Veranlagungsverordnung: Die Form steht nicht entgegen, wenn sie zur Liste gehört und ihre
Voraussetzungen erfüllt sind. Bundesschatzscheine sind seit 12. Mai 2026 zulässig; davor und für jede andere Form zählt `verordnung`
(gibt es eine andere Verordnung nach Abs 2?).
@key 20000783/p6/abs1
@key 20000783/p6/abs2
@key 20001389/p1@LOO40026854 -/
def veranlagungSteht (v : Veranlagung) (f : VeranlagungsFakten) (verordnung : Wertung) (stichtag : Datum) : Wertung :=
  if Datum.lt stichtag inkraft then offen else
  match v with
  | .einlagen => ofBool f.euro
  | .anleihePfandbrief => und (ofBool f.euro) f.gutesRating
  | .euroFonds => und (ofBool f.euro) (ofBool f.ohneWaehrungsrisiko)
  | .darlehenGebietskoerperschaft => ofBool f.gebietskoerperschaft
  | .bundesschatz => if Datum.le { jahr := 2026, monat := 5, tag := 12 } stichtag then ja else verordnung
  | .andere => verordnung

/-- **Befund (§ 6 Abs 1 Z 1, „in Euro“):** Eine Einlage, die nicht auf Euro lautet, steht entgegen. -/
theorem ooefgsvg_einlage_fremdwaehrung_nein (f : VeranlagungsFakten) (verordnung : Wertung) (s : Datum) (h : f.euro = false)
    (hs : Datum.lt s inkraft = false) : veranlagungSteht .einlagen f verordnung s = nein := by
  simp [veranlagungSteht, h, hs, ofBool]

/-- Nicht-Leerheit: Ein Darlehen an eine Gebietskörperschaft zu Veranlagungszwecken steht nicht entgegen; eine Anleihe mit unbestimmtem Rating ist offen. -/
theorem darlehen_und_rating :
    veranlagungSteht .darlehenGebietskoerperschaft
      { euro := false, gutesRating := nein, ohneWaehrungsrisiko := false, gebietskoerperschaft := true } nein ⟨2026, 1, 1⟩ = ja ∧
    veranlagungSteht .anleihePfandbrief
      { euro := true, gutesRating := offen, ohneWaehrungsrisiko := true, gebietskoerperschaft := false } nein ⟨2026, 1, 1⟩ = offen := by
  decide

/-- **Befund (§ 1 Bundesschatz-Veranlagungsverordnung):** Seit 12. Mai 2026 stehen Bundesschatzscheine nicht entgegen. -/
theorem ooefgsvg_bundesschatz_seit_mai_2026 (f : VeranlagungsFakten) (verordnung : Wertung) (s : Datum)
    (h : Datum.le { jahr := 2026, monat := 5, tag := 12 } s = true)
    (hs : Datum.lt s inkraft = false) : veranlagungSteht .bundesschatz f verordnung s = ja := by
  simp [veranlagungSteht, h, hs]

example : veranlagungSteht .bundesschatz ⟨true, offen, true, false⟩ nein ⟨2026, 5, 12⟩ = ja :=
  ooefgsvg_bundesschatz_seit_mai_2026 _ _ _ (by decide) (by decide)

theorem ooefgsvg_bundesschatz_davor :
    veranlagungSteht .bundesschatz ⟨true, offen, true, false⟩ nein ⟨2026, 5, 11⟩ = nein ∧
    veranlagungSteht .euroFonds ⟨true, offen, true, false⟩ nein ⟨2026, 1, 1⟩ = ja ∧
    veranlagungSteht .euroFonds ⟨true, offen, false, false⟩ nein ⟨2026, 1, 1⟩ = nein := by decide

/-! ## § 8: Vier-Augen-Prinzip und Ausnahmen -/

/-- Die Geschäftsarten des § 8 Abs 2 Oö: Einlagen nach § 6 Abs 1 Z 1 (Z 1), alle sonstigen Finanzgeschäfte nur mit Gutachten (Z 2). -/
inductive Geschaeftsart where
  /-- Veranlagung nach § 6 Abs 1 Z 1 (Einlagen). -/
  | einlageZ1
  /-- Sonstige Finanzgeschäfte (Z 2): nur mit Gutachten. -/
  | sonstig
  deriving DecidableEq, Repr

/-- Tatsachen und Wertungen für die Ausnahme vom Vier-Augen-Prinzip (alle Felder Pflicht). -/
structure AusnahmeFakten where
  /-- Ist der Rechtsträger das Land? Dann gibt es keine Ausnahme. -/
  istLand : Bool
  /-- Nicht genügend Personen nach § 7 (Wertung). -/
  zuWenigPersonen : Wertung
  /-- Anstellung weiterer Personen unverhältnismäßig (Wertung). -/
  unverhaeltnismaessig : Wertung
  /-- Art des beabsichtigten Geschäfts. -/
  art : Geschaeftsart
  /-- Schriftliches Gutachten nach § 8 Abs 2 Z 2 und Abs 3 zu diesem Geschäft (Wertung). -/
  gutachten : Wertung
  /-- Fallen auch alle übrigen Geschäfte des Rechtsträgers unter Z 1 oder 2? (Wertung; ohne andere Geschäfte `ja`.) -/
  uebrigeErfasst : Wertung

/-- § 8 Abs 2 Oö: Die Ausnahme gilt nicht für das Land (`nein`). Sonst gilt sie nur, wenn alle Voraussetzungen zutreffen; sonstige Geschäfte
(auch Fremdfinanzierungen) verlangen das Gutachten. Fallen andere Geschäfte nicht darunter, ist offen (Wortlaut ohne ‚nur‘, siehe Annahmen).
@key 20000783/p8/abs2
@nicht-modelliert 20000783/p8/abs3: Anforderungen an das Gutachten (befugte Einrichtung, keine gesellschaftsrechtliche Verbindung); in der Wertung `gutachten` enthalten.
@nicht-modelliert 20000783/p8/abs4: Sollvorschrift zur Trennung von Vorbereitung und Abwicklung; ohne Rechtsfolge, kein Ergebnis. -/
def vierAugenAusnahme (f : AusnahmeFakten) : Wertung :=
  if f.istLand then nein
  else
    let artOk : Wertung :=
      match f.art with
      | .einlageZ1 => ja
      | .sonstig => f.gutachten
    und f.zuWenigPersonen (und f.unverhaeltnismaessig (und artOk (oder f.uebrigeErfasst offen)))

/-- § 8 Abs 1 Oö: Vor dem Abschluss müssen „zwei geeignete Personen (§ 7) in die Prüfung und Auswahl der Finanzgeschäfte eingebunden“ sein; sonst
hilft nur die Ausnahme nach Abs 2. Unabhängigkeit oder eine dokumentierte Empfehlung verlangt Abs 1 nicht.
@key 20000783/p8/abs1 -/
def vierAugenSteht (zweiGeeigneteEingebunden : Bool) (ausnahme : Wertung) : Wertung :=
  oder (ofBool zweiGeeigneteEingebunden) ausnahme

/-- Eine Gemeinde ohne genügend Personen, die nur eine Einlage macht. -/
def beispielAusnahme : AusnahmeFakten :=
  { istLand := false, zuWenigPersonen := ja, unverhaeltnismaessig := ja, art := .einlageZ1, gutachten := nein, uebrigeErfasst := ja }

theorem ooefgsvg_vier_augen_ausnahme_beispiele :
    vierAugenAusnahme beispielAusnahme = ja ∧
    vierAugenAusnahme { beispielAusnahme with uebrigeErfasst := nein } = offen ∧
    vierAugenAusnahme { beispielAusnahme with art := .sonstig } = nein ∧
    vierAugenAusnahme { beispielAusnahme with art := .sonstig, gutachten := ja } = ja ∧
    vierAugenAusnahme { beispielAusnahme with istLand := true } = nein ∧
    vierAugenSteht true nein = ja ∧ vierAugenSteht false nein = nein := by decide

/-! ## § 13: Übergangsbestimmungen -/

/-- Ende der Anpassungsfrist nach § 13 Abs 1 Z 3 Oö. -/
def anpassungsEnde : Datum := { jahr := 2017, monat := 12, tag := 31 }

/-- Ein späterer Endtermin der Abbaustrategie. -/
structure SpaeterEndtermin where
  datum : Datum
  /-- Zustimmung: Landesregierung. -/
  zustimmung : Wertung
  /-- Entspricht nach Art oder Volumen der Geschäfte der Sparsamkeit, Wirtschaftlichkeit und Zweckmäßigkeit, das Risiko ist vertretbar. -/
  begruendet : Wertung

/-- § 13 Abs 1 und 2: Anschlussfinanzierung oder Absicherung entgegen dem Gesetz nur zu einem Geschäft aus der Zeit vor Inkrafttreten und mit rechtzeitig
(bis 31. Mai 2015, ein Sonntag) übermittelter Strategie (`strategie`; ob eine am Montag, 1. Juni 2015 eingelangte Strategie genügt, lässt der
Text offen, dann Eingabe `offen`). Bis 31. Dezember 2017 genügt das mit der Anpassung, danach nur ein späterer Endtermin.
`anschlussZuAltgeschaeft`: Es ist eine Anschlussfinanzierung oder risikoreduzierende Absicherung im direkten Zusammenhang mit einem vor
Inkrafttreten abgeschlossenen Geschäft. `anpassung`: Die widersprechenden Geschäfte werden nach der Strategie bis zum Endtermin angepasst.
Vor Inkrafttreten `offen`.
@key 20000783/p13/abs1
@key 20000783/p13/abs2 -/
def uebergangRollierung (anschlussZuAltgeschaeft strategie anpassung : Wertung) (heute : Datum) (spaeter : Option SpaeterEndtermin) :
    Wertung :=
  if Datum.lt heute inkraft then offen else
  und anschlussZuAltgeschaeft (und strategie (und anpassung
    (if Datum.le heute anpassungsEnde then ja
     else match spaeter with
       | none => nein
       | some e => und e.zustimmung (und e.begruendet (ofBool (Datum.le heute e.datum))))))

theorem ooefgsvg_rollierung_grenzen :
    uebergangRollierung ja ja ja ⟨2017, 12, 31⟩ none = ja ∧
    uebergangRollierung ja ja ja ⟨2018, 1, 1⟩ none = nein ∧
    uebergangRollierung ja ja ja ⟨2019, 12, 31⟩ (some ⟨⟨2019, 12, 31⟩, ja, ja⟩) = ja ∧
    uebergangRollierung ja ja ja ⟨2020, 1, 1⟩ (some ⟨⟨2019, 12, 31⟩, ja, ja⟩) = nein ∧
    uebergangRollierung ja ja ja ⟨2018, 1, 1⟩ (some ⟨⟨2019, 12, 31⟩, ja, offen⟩) = offen ∧
    uebergangRollierung ja ja ja ⟨2018, 1, 1⟩ (some ⟨⟨2019, 12, 31⟩, nein, ja⟩) = nein ∧
    uebergangRollierung nein ja ja ⟨2017, 1, 1⟩ none = nein ∧
    uebergangRollierung ja ja nein ⟨2017, 1, 1⟩ none = nein ∧
    uebergangRollierung ja ja ja ⟨2014, 8, 1⟩ none = ja ∧
    uebergangRollierung ja ja ja ⟨2014, 7, 31⟩ none = offen := by decide

end AustrianLawLean.OoeFGSVG.Gesetz
