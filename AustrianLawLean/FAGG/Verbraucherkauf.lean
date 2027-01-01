import AustrianLawLean.FAGG.Ruecktrittsfrist

/-!
# Verbraucherkauf, Fernabsatz und Gewährleistung (FAGG, VGG, ABGB, KSchG)

Fassung: RIS, geltende Fassung am 3. Dezember 2026.
* FAGG (Gesetzesnummer `20008847`): § 11 (`NOR40162337`), § 12 (`NOR40162338`), § 14 (`NOR40245433`),
  § 15 (`NOR40162341`), § 18 (`NOR40245435`)
* VGG (Gesetzesnummer `20011654`): § 3 (`NOR40237864`), § 10 (`NOR40279639`, inkl. Abs 2a „Recht auf
  Reparatur“ 2026), § 11 (`NOR40237872`), § 12 (`NOR40279640`, inkl. Abs 2a)
* ABGB (Gesetzesnummer `10001622`): § 922 (`NOR40018128`), § 924 (`NOR40018129`), § 932 (`NOR40237219`),
  § 933 (`NOR40237220`)
* KSchG (Gesetzesnummer `10002462`): § 9 (`NOR40237225`)

Zitate (gekürzt, vollständiger Wortlaut im RIS):
* § 11 Abs 1 FAGG: „Der Verbraucher kann von einem Fernabsatzvertrag oder einem außerhalb von
  Geschäftsräumen geschlossenen Vertrag binnen 14 Tagen ohne Angabe von Gründen zurücktreten.“
* § 12 Abs 1 FAGG: „Ist der Unternehmer seiner Informationspflicht nach § 4 Abs. 1 Z 8 nicht
  nachgekommen, so verlängert sich die in § 11 vorgesehene Rücktrittsfrist um zwölf Monate.“
  Abs 2: Bei Nachholung innerhalb von zwölf Monaten endet die Frist 14 Tage ab Informationserhalt.
* § 14 Abs 1 FAGG: Rückerstattung aller Zahlungen (inkl. Standard-Lieferkosten) binnen 14 Tagen
  mit demselben Zahlungsmittel (anderes Zahlungsmittel, etwa Gutschein, nur bei ausdrücklicher
  Vereinbarung ohne Kosten).
* § 15 Abs 2, 4, 5 FAGG: Rücksendekosten trägt der Verbraucher nur bei vorheriger Unterrichtung;
  ohne Belehrung nach § 4 Abs 1 Z 8 haftet der Verbraucher „in keinem Fall für einen Wertverlust der
  Ware“; außer den gesetzlichen Zahlungen dürfen dem Verbraucher „keine sonstigen Lasten auferlegt
  werden“.
* § 18 FAGG: Ausnahmen vom Rücktrittsrecht (u. a. Maßanfertigung Z 3, entsiegelte Hygieneartikel
  Z 5, entsiegelte Software Z 8, digitale Inhalte bei ausdrücklicher Zustimmung, Verlustbestätigung
  und Bestätigung Z 11); nach Abs 4 gelten Z 1 lit a, Z 2, Z 3 und Z 5 nicht bei bestimmten
  unerbetenen Hausbesuchen (z. B. Aufkleber, 20–7 Uhr, Sonn- oder Feiertag, Zahlung > 250 €).
* § 3 VGG: Abweichungen zum Nachteil des Verbrauchers vor Mängelanzeige sind unwirksam.
* § 10 VGG: Gewährleistungsfrist 2 Jahre (Abs 1); **Abs 2a (neu 2026):** „Kommt es nach § 12 Abs. 2
  zu einer Verbesserung, um den mangelfreien Zustand der Ware herzustellen, so verlängert sich die
  Gewährleistungsfrist einmal um ein Jahr.“ Abs 4: Verkürzung bei gebrauchten Waren auf 1 Jahr nur,
  wenn „im Einzelnen ausgehandelt“ (bei Kfz zusätzlich > 1 Jahr seit Erstzulassung).
* § 11 Abs 1 VGG vs. § 924 ABGB: Vermutung der Mangelhaftigkeit bei Übergabe gilt im VGG **1 Jahr**
  (12 Monate), im ABGB (Privat- und B2B-Kauf) **6 Monate**.
* § 12 VGG & § 932 ABGB: Primäre Behelfe (Verbesserung oder Austausch nach Wahl des Verbrauchers;
  § 12 Abs 2a VGG: Informationspflicht über Wahlrecht und Verlängerung nach § 10 Abs 2a); sekundäre
  Behelfe (Preisminderung oder Vertragsauflösung bei nicht geringfügigem Mangel).
* § 933 Abs 1 und 3 ABGB: 2 Jahre beweglich, 3 Jahre unbeweglich, plus 3 Monate Verjährungsfrist.
* § 9 KSchG: Gewährleistungsrechte des Verbrauchers können vor Kenntnis des Mangels nicht
  ausgeschlossen oder eingeschränkt werden.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

* **OGH RS0135514** (`5Ob168/24b`, 23.9.2025, `ECLI:AT:OGH0002:2025:RS0135514`): Ausreichende
  vorvertragliche Kaufinformationen beseitigen das Rücktrittsrecht nach § 11 FAGG nicht.
* **OGH RS0134625** (`3Ob191/23v`, 13.11.2023, `ECLI:AT:OGH0002:2023:RS0134625`): Das
  Rücktrittsrecht nach § 11 Abs 1 FAGG besteht nur beim erstmaligen Vertragsabschluss, nicht bei
  automatischer Verlängerung nach ordnungsgemäßer Information über die Kostenpflicht.
* **OGH RS0131235** (`3Ob237/16y`, 26.1.2017, `ECLI:AT:OGH0002:2017:RS0131235`): Ein während der
  Messedauer benützter Messestand ist ein Geschäftsraum (§ 3 Z 3 FAGG) — kein FAGG-Rücktrittsrecht.
* **OGH RS0131792** (`8Ob122/17z`, `ECLI:AT:OGH0002:2017:RS0131792`): § 18 Abs 1 Z 1 FAGG schützt
  den Unternehmer erst bei *vollständig* erbrachter Dienstleistung nach Zustimmung und Bestätigung.
* **OGH RS0065562** (`ECLI:AT:OGH0002:1982:RS0065562`) und **OGH RS0122042**
  (`ECLI:AT:OGH0002:2007:RS0122042`): § 9 KSchG ordnet die Unabdingbarkeit der
  Verbrauchergewährleistung an und verbietet auch Umgehungen über einschränkende
  Leistungsbeschreibungen.

* **LG Feldkirch RFE0100031** (`ECLI:AT:LG00929:2015:RFE0100031`, zweite Instanz): Bei Maßanfertigungen (§ 18 Abs 1 Z 3) sei der Rücktritt zulässig, solange mit dem Anfertigen noch nicht begonnen wurde. Der EuGH hat zur Richtlinie 2011/83 anders
  entschieden (C-529/19, CELEX `62019CJ0529`, 21. Oktober 2020): Die Ausnahme gilt nach dem Urteil, ob der Unternehmer mit der Herstellung begonnen hat oder nicht. `ausnahmeGreift` folgt dem Wortlaut und dem EuGH.

## Spannungen

### § 18 Abs 1 Z 3: Maßanfertigung vor Beginn der Fertigung

* **Art:** Gerichte.
* **Wortlaut:** „Waren, die nach Kundenspezifikationen angefertigt werden“.
* **Rechtsprechung:** LG Feldkirch RFE0100031 lässt den Rücktritt vor Beginn der Fertigung zu; EuGH C-529/19 verneint das.
* **Modell:** Folgt dem Wortlaut und dem EuGH.

## Annahmen

* § 18 Abs 4 nimmt nur Z 1 lit a zurück, und die lit a gilt bei Zahlungspflicht. Die Funktion unterscheidet bei vollständig erbrachten Dienstleistungen nicht, ob gezahlt werden muss; bei einer unentgeltlichen Dienstleistung gegen Daten an der Haustür
  mit Druck antwortet sie deshalb zu weit (Recht bejaht).

## Befunde

* **Recht auf Reparatur (VGG § 10 Abs 2a, 2026) verlängert Gewährleistung von 24 auf 36 Monate
  (`verbesserung_verlaengert_einmal_auf_36`):** Wählt der Verbraucher statt Austausch die
  Verbesserung (Reparatur), verlängert sich die Gewährleistungsfrist einmalig um 12 Monate auf 3 Jahre
  — eine zweite Reparatur verlängert sie aber nicht weiter auf 4 Jahre.
* **Beweislast-Schere zwischen Monat 7 und 12 (`vermutungsfrist_vgg_vs_abgb`):** Im Verbraucherkauf
  (§ 11 Abs 1 VGG) gilt die Mangelvermutung 12 Monate lang, im Privat- und B2B-Kauf (§ 924 ABGB) nur
  6 Monate. Im 7. bis 12. Monat kehrt sich die Beweislast je nach Verkäuferstatus um.
* **Fehlende Rücktrittsbelehrung schützt den Verbraucher zweifach (`ohne_belehrung_zweifacher_schutz`):**
  Unterlässt der Online-Shop die Belehrung nach § 4 Abs 1 Z 8 FAGG, verlängert sich erstens die Frist
  um 12 Monate (§ 12 Abs 1) und entfällt zweitens *jede* Haftung für Wertverlust der Ware (§ 15 Abs 4
  Satz 2). Die Rücksendekosten (§ 15 Abs 2) hängen dagegen allein von der eigenen Kosteninformation
  nach § 4 Abs 1 Z 9 ab (`ruecksendekosten_unabhaengig_von_ruecktrittsbelehrung`).
* **Informationspflicht nach § 12 Abs 2a VGG erst im Mangelfall (`abhilfe_hinweis_im_mangelfall`):**
  Der Unternehmer muss über Wahlrecht (Verbesserung/Austausch) und die 1-Jahres-Verlängerung nach
  § 10 Abs 2a erst informieren, wenn er die Abhilfe erbringen will (§ 12 Abs 2a: „Bevor der Unternehmer die Abhilfe erbringt“) — es handelt sich nicht um eine
  vorvertragliche AGB-Pflicht.
* **Gebrauchtwaren-Verkürzung nie per AGB (`gebraucht_verkuerzung_nie_in_agb`):** Eine Verkürzung
  der Gewährleistungsfrist für gebrauchte Waren auf 1 Jahr (§ 10 Abs 4 VGG) ist in AGB ohne
  Einzelaushandlung immer unwirksam — und bei Gebrauchtwagen, deren Erstzulassung höchstens 1 Jahr
  zurückliegt, selbst im ausgehandelten Einzelvertrag unwirksam!
* **Haustürgeschäft unter Druck bricht Ausnahmen (§ 18 Abs 4 FAGG, `unerbetener_besuch_bricht_ausnahme`):**
  Bei unerbetenem Hausbesuch nach 20 Uhr, an Sonn- oder Feiertagen, trotz Aufkleber oder mit
  Sofortzahlung > 250 € verliert der Unternehmer selbst die Ausnahmen für Maßanfertigung (Z 3) und
  Hygieneartikel (Z 5).

## Nicht modelliert

* § 18 Abs 1 Z 2, 4, 6, 7, 9, 10: die Merkmale selbst (Schwankung, Verderblichkeit, Vermischung, Terminvereinbarung) sind Eingaben.
* Detailregeln zu digitalen Leistungen mit fortlaufender Bereitstellung (§§ 10 Abs 2, 16–22 VGG) und
  Aktualisierungspflicht (§ 7 VGG).
* Allgemeine Rücktrittsrechte nach § 3 KSchG, Rücktrittsknopf-Detailtechnik und gerichtliche
  Fristenberechnung nach Kalendertagen (§ 902 ABGB).
* Schadenersatz statt Gewährleistung (§ 933a ABGB); der Händlerregress (§ 933b ABGB) steht in `VGG.Rueckgriff`.

## Nicht modelliert

Gewährleistung wird hier nur in Teilaussagen gerechnet; vollständig in `VGG.Frist`, `VGG.Behelfe` und `VGG.Zwingend`.

@nicht-modelliert 10001622/p933/abs2: Verjährung, rechnet das ABGB-Modul zur Verjährung.
@nicht-modelliert 10001622/p933/abs3: Verjährung, rechnet das ABGB-Modul zur Verjährung.
@nicht-modelliert 10001622/p933/abs4: Verjährung, rechnet das ABGB-Modul zur Verjährung.
@nicht-modelliert 10002462/p9/t1: Die Unwirksamkeit geht in die AGB-Prüfung nur als Eingabe ein.
@nicht-modelliert 20011654/p3/t1: Zwingendes Recht, rechnet `VGG.Zwingend`.
@nicht-modelliert 20011654/p10/abs2: Beginn und Dauer im Einzelnen, rechnet `VGG.Frist`.
@nicht-modelliert 20011654/p10/abs3: Verjährungsfrist, rechnet `VGG.Frist`.
@nicht-modelliert 20011654/p11/abs2: Vermutung bei digitalen Leistungen, rechnet `VGG.Frist`.
@nicht-modelliert 20011654/p12/abs1: Abhilfen, rechnet `VGG.Behelfe`.
@nicht-modelliert 20011654/p12/abs2: Abhilfen, rechnet `VGG.Behelfe`.
@nicht-modelliert 20011654/p12/abs3: Abhilfen, rechnet `VGG.Behelfe`.
@nicht-modelliert 20011654/p12/abs4: Abhilfen, rechnet `VGG.Behelfe`.
@nicht-modelliert 20011654/p12/abs5: Abhilfen, rechnet `VGG.Behelfe`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 11, 12, 14, 15, 18 FAGG, §§ 3, 10–12 VGG (inkl. Recht auf Reparatur 2026), §§ 922, 924, 932, 933 ABGB, § 9 KSchG, sechs OGH-Rechtssätze | `ausnahmen_greifen`, `ausnahmen_ohne_bedingung`, `druck_nimmt_nur_bestimmte_ausnahmen`, `ohne_belehrung_zweifacher_schutz`, `ruecksendekosten_unabhaengig_von_ruecktrittsbelehrung`, `abhilfe_hinweis_im_mangelfall`, `verbesserung_verlaengert_einmal_auf_36`, `vermutungsfrist_vgg_vs_abgb`

namespace AustrianLawLean.FAGG.Verbraucherkauf

/-! ## Rücktrittsrecht im Fernabsatz und bei Auswärtsgeschäften (§§ 11, 12, 14, 15, 18 FAGG) -/

/-- Art des Vertragsabschlusses (FAGG § 11, OGH RS0131235). -/
inductive AbschlussOrt where
  /-- Online-Shop, Telefon, Brief (Fernabsatzvertrag). -/
  | fernabsatz
  /-- Außerhalb von Geschäftsräumen (z. B. Haustür, Werbefahrt). -/
  | ausserhalbGeschaeftsraeume
  /-- Im Geschäftslokal oder am Messestand (OGH RS0131235: kein FAGG-Rücktrittsrecht). -/
  | geschaeftsraumOderMessestand
  deriving DecidableEq, Repr

/-- Die Ausnahmetatbestände des § 18 Abs 1 bis 3 FAGG (`NOR40245435`, Stand 29. Dezember 2026). -/
inductive RuecktrittsAusnahme where
  | keine
  /-- Z 1 lit a: vollständig erbrachte Dienstleistung; bei Zahlungspflicht nach ausdrücklicher Zustimmung zum Beginn und Bestätigung des Rechtsverlusts
      (`voraussetzungenErfuellt`; ohne Zahlungspflicht genügt die vollständige Erbringung). -/
  | dienstleistungVollstaendig (voraussetzungenErfuellt : Bool)
  /-- Z 1 lit b: wie lit a, aber auf ausdrücklich verlangten Reparaturbesuch (§ 18 Abs 4 nimmt diesen Fall nicht zurück). -/
  | dienstleistungReparaturbesuch (voraussetzungenErfuellt : Bool)
  /-- Z 2: Preis hängt von Schwankungen am Finanzmarkt ab, auf die der Unternehmer keinen Einfluss hat und die in der Rücktrittsfrist auftreten können. -/
  | finanzmarktPreis
  /-- Z 3: Ware nach Kundenspezifikation / Maßanfertigung. -/
  | massanfertigung
  /-- Z 4: Waren, die schnell verderben oder deren Verfallsdatum schnell überschritten würde. -/
  | verderblich
  /-- Z 5: versiegelte Hygiene- oder Gesundheitsware nach Entfernung der Versiegelung. -/
  | hygieneEntsiegelt
  /-- Z 6: Waren, die nach der Lieferung untrennbar mit anderen Gütern vermischt wurden. -/
  | vermischt
  /-- Z 7: Alkohol, Preis bei Vertragsschluss vereinbart, Lieferung frühestens nach 30 Tagen, Wert abhängig vom Markt (`alleBedingungen`). -/
  | alkoholTerminlieferung (alleBedingungen : Bool)
  /-- Z 8: versiegelte Software / Ton- oder Videoaufnahmen nach Entsiegelung. -/
  | softwareEntsiegelt
  /-- Z 9: Zeitungen, Zeitschriften, Illustrierte; nicht bei Abonnements. -/
  | zeitschrift (abonnement : Bool)
  /-- Z 10: Beherbergung (nicht zu Wohnzwecken), Warenbeförderung, Kfz-Miete, Speisen und Getränke, Freizeit-Dienstleistungen mit vertraglich
      vorgesehenem Zeitpunkt oder Zeitraum (`terminVorgesehen`). -/
  | terminDienstleistung (terminVorgesehen : Bool)
  /-- Z 11: digitale Inhalte (Download/Stream) nach Zustimmung, Verlustbestätigung & Bestätigung. -/
  | digitalerInhalt (voraussetzungenErfuellt : Bool)
  /-- § 18 Abs 2: dringende Reparatur- oder Instandhaltungsarbeiten auf ausdrückliche Aufforderung; nicht für Leistungen, die nicht verlangt wurden, und Waren,
      die nicht unbedingt als Ersatzteile nötig sind (`nurVerlangtesUndNoetiges`). -/
  | dringendeReparatur (ausdruecklichAufgefordert nurVerlangtesUndNoetiges : Bool)
  /-- § 18 Abs 3: Vertrag auf öffentlicher Versteigerung. -/
  | oeffentlicheVersteigerung
  deriving DecidableEq, Repr

/-- § 18 Abs 4: Kippt ein unerbetener Besuch in der Wohnung oder ein Ausflug einen Teil der Ausnahmen? Lesart: Beim Ausflug braucht es kein ‚unerbeten‘ (Wortlaut „eines unerbetenen Besuchs …
    in der Wohnung … oder auf einem Ausflug“; RL 2019/2161 zur Änderung von Art 16 RL 2011/83 nennt die Ausflüge neben den unerbetenen Besuchen ohne dieses Beiwort);
    die Gegenlesart bezieht ‚unerbeten‘ auch auf den Ausflug. Er hat stattgefunden trotz erkennbaren Widerspruchs (Z 1),
    zwischen 20 und 7 Uhr oder an Sonn- oder Feiertag (Z 2), mit Zahlung von mehr als 250 € am Tag des Abschlusses im Beisein des Unternehmers (Z 3) oder gegen die GewO (Z 4).
    * @key 20008847/p18/abs4/satz1
    * @key 20008847/p18/abs4/z1
    * @key 20008847/p18/abs4/z2
    * @key 20008847/p18/abs4/z3
    * @key 20008847/p18/abs4/z4 -/
def unterDruck (unerbetenOderAusflug trotzWiderspruch nachtOderFeiertag : Bool) (sofortZahlungCent : Nat) (gegenGewO : Bool) : Bool :=
  unerbetenOderAusflug && (trotzWiderspruch || nachtOderFeiertag || decide (25000 < sofortZahlungCent) || gegenGewO)

/-- Sachverhalt eines Fernabsatz- oder Auswärtsgeschäfts (§§ 11, 12, 15, 18 FAGG). -/
structure FernabsatzKauf where
  verbraucher : Bool
  ort : AbschlussOrt
  /-- OGH RS0134625: Erstabschluss (true) vs. bloße automatische Verlängerung nach Information (false). -/
  erstabschluss : Bool
  /-- § 18 Abs 4: Unerbetener Hausbesuch unter Druck (Aufkleber, 20–7 Uhr, Sonn- oder Feiertag oder > 250 €). -/
  unerbetenerBesuchUnterDruck : Bool
  ausnahme : RuecktrittsAusnahme
  /-- § 4 Abs 1 Z 8, § 12: Wurde ordnungsgemäß über das Rücktrittsrecht belehrt? -/
  ueberRuecktrittsrechtBelehrt : Bool
  /-- § 15 Abs 2: Wurde der Verbraucher vorab über seine Rücksendekostenpflicht informiert? -/
  ueberRuecksendekostenBelehrt : Bool
  deriving DecidableEq, Repr

/-- Greift eine wirksame Ausnahme vom Rücktrittsrecht nach § 18 Abs 1 bis 4 FAGG? § 18 Abs 4 nimmt bei unerbetenem Besuch unter Druck (`unterDruck`, nur bei außerhalb von
    Geschäftsräumen geschlossenen Verträgen) die Ausnahmen Z 1 lit a, Z 2, Z 3 und Z 5 zurück, sonst keine.
    * @key 20008847/p18/abs1/satz1
    * @key 20008847/p18/abs1/z1/satz1
    * @key 20008847/p18/abs1/z1/lita
    * @key 20008847/p18/abs1/z1/litb
    * @key 20008847/p18/abs1/z2
    * @key 20008847/p18/abs1/z3
    * @key 20008847/p18/abs1/z4
    * @key 20008847/p18/abs1/z5
    * @key 20008847/p18/abs1/z6
    * @key 20008847/p18/abs1/z7
    * @key 20008847/p18/abs1/z8
    * @key 20008847/p18/abs1/z9
    * @key 20008847/p18/abs1/z10
    * @key 20008847/p18/abs1/z11/satz1
    * @key 20008847/p18/abs1/z11/lita
    * @key 20008847/p18/abs1/z11/litb
    * @key 20008847/p18/abs1/z11/litc
    * @key 20008847/p18/abs2/satz1
    * @key 20008847/p18/abs2/satz2
    * @key 20008847/p18/abs3 -/
def ausnahmeGreift (k : FernabsatzKauf) : Bool :=
  let druckAusschluss := k.ort == .ausserhalbGeschaeftsraeume && k.unerbetenerBesuchUnterDruck
  match k.ausnahme with
  | .keine => false
  | .dienstleistungVollstaendig ok => ok && !druckAusschluss
  | .dienstleistungReparaturbesuch ok => ok
  | .finanzmarktPreis => !druckAusschluss
  | .massanfertigung => !druckAusschluss
  | .verderblich => true
  | .hygieneEntsiegelt => !druckAusschluss
  | .vermischt => true
  | .alkoholTerminlieferung ok => ok
  | .softwareEntsiegelt => true
  | .zeitschrift abo => !abo
  | .terminDienstleistung termin => termin
  | .digitalerInhalt ok => ok
  | .dringendeReparatur aufgefordert nur => aufgefordert && nur
  | .oeffentlicheVersteigerung => true

/-- Besteht grundsätzlich ein FAGG-Rücktrittsrecht (§§ 11, 18 FAGG, OGH RS0131235, RS0134625)? -/
def hatRuecktrittsrecht (k : FernabsatzKauf) : Bool :=
  k.verbraucher &&
  k.ort != .geschaeftsraumOderMessestand &&
  k.erstabschluss &&
  !ausnahmeGreift k

/-- Rücktrittsfrist in Tagen ab dem Fristbeginn `beginn` (§ 11 Abs 1: 14 Tage; § 12 Abs 1: ohne Belehrung zwölf Monate länger, nach dem
    Kalender; 0, wenn kein Rücktrittsrecht besteht). Frühester und spätester letzter Tag der beiden Zählreihenfolgen
    (`Ruecktrittsfrist.rechnerisch`), ohne Verschiebung an freien Tagen; das Ende mit Kalender rechnet `Ruecktrittsfrist.fristende`. -/
def ruecktrittsfristTage (k : FernabsatzKauf) (beginn : Grundlagen.Datum) : Nat × Nat :=
  if !hatRuecktrittsrecht k then (0, 0)
  else if k.ueberRuecktrittsrechtBelehrt then (14, 14)
  else
    ((Ruecktrittsfrist.rechnerisch beginn .nie).1 - beginn.toTag, (Ruecktrittsfrist.rechnerisch beginn .nie).2 - beginn.toTag)

/-- Muss der Verbraucher die Rücksendekosten tragen (§ 15 Abs 2 FAGG)?
    Die Kosten entfallen nur, wenn der Unternehmer sie übernimmt oder die Unterrichtung über die
    Kostentragungspflicht (§ 4 Abs 1 Z 9) unterlassen hat — nicht allein wegen fehlender
    Rücktrittsbelehrung (§ 4 Abs 1 Z 8).
    * @key 20008847/p15/abs2 -/
def verbraucherTraegtRuecksendekosten (k : FernabsatzKauf) (unternehmerUebernimmt : Bool) : Bool :=
  !unternehmerUebernimmt && k.ueberRuecksendekostenBelehrt

/-- Kann der Verbraucher überhaupt für einen Wertverlust der Ware haften (§ 15 Abs 4 FAGG)?
    * @key 20008847/p15/abs4/satz1
    * @key 20008847/p15/abs4/satz2 -/
def wertersatzMoeglich (k : FernabsatzKauf) (ueberPruefungHinausGenutzt : Bool) : Bool :=
  k.ueberRuecktrittsrechtBelehrt && ueberPruefungHinausGenutzt

/-- § 14 Abs 1, § 15 Abs 1: letzter rechnerischer Tag, an dem die Ware abzusenden (ab Abgabe der Erklärung) und das Geld zurückzuzahlen ist (ab Zugang der Erklärung): 14 Tage.
    Die Verschiebung an freien Tagen ist nicht gerechnet.
    * @key 20008847/p14/abs1/satz1
    * @key 20008847/p15/abs1/satz1 -/
def rueckabwicklungEnde (tag : Nat) : Nat := tag + 14

/-- § 15 Abs 1: Muss der Verbraucher die Ware zurückstellen? Nicht, wenn der Unternehmer angeboten hat, sie abzuholen; die Frist ist gewahrt, wenn sie bis zum Ende abgesendet wird.
    * @key 20008847/p15/abs1/satz1
    * @key 20008847/p15/abs1/satz2 -/
def rueckstellungGewahrt (abholungAngeboten : Bool) (erklaerung absendung : Nat) : Bool :=
  abholungAngeboten || decide (absendung ≤ rueckabwicklungEnde erklaerung)

/-- § 14 Abs 3: Der Unternehmer darf die Rückzahlung beim Warenkauf zurückhalten, bis er die Ware hat oder einen Nachweis der Rücksendung;
    nicht, wenn er angeboten hat, die Ware selbst abzuholen.
    * @key 20008847/p14/abs3 -/
def rueckzahlungZurueckhaltbar (abholungAngeboten wareZurueck nachweisRuecksendung : Bool) : Bool :=
  !abholungAngeboten && !wareZurueck && !nachweisRuecksendung

/-- § 15 Abs 3: Muss der Unternehmer die Ware selbst abholen? Nur außerhalb von Geschäftsräumen, wenn sie beim Vertragsschluss in die Wohnung geliefert wurde und üblicherweise nicht per Post versandt wird.
    * @key 20008847/p15/abs3 -/
def abholpflicht (ort : AbschlussOrt) (inDieWohnungGeliefert nichtPostueblich : Bool) : Bool :=
  ort == .ausserhalbGeschaeftsraeume && inDieWohnungGeliefert && nichtPostueblich

/-- Befund (§§ 14, 15 FAGG): am 14. Tag gewahrt, am 15. nicht; Abholangebot; Zurückhalten nur ohne Ware, Nachweis und Abholangebot; Abholpflicht nur beim Haustürkauf mit sperriger Ware. -/
theorem rueckabwicklung_grenzen :
    rueckstellungGewahrt false 100 114 = true ∧ rueckstellungGewahrt false 100 115 = false ∧ rueckstellungGewahrt true 100 200 = true ∧
    rueckzahlungZurueckhaltbar false false false = true ∧ rueckzahlungZurueckhaltbar false true false = false ∧ rueckzahlungZurueckhaltbar false false true = false ∧
    rueckzahlungZurueckhaltbar true false false = false ∧
    abholpflicht .ausserhalbGeschaeftsraeume true true = true ∧ abholpflicht .fernabsatz true true = false ∧
    abholpflicht .ausserhalbGeschaeftsraeume false true = false ∧ abholpflicht .ausserhalbGeschaeftsraeume true false = false := by
  decide

/-- Befund zu §§ 12 Abs 1 und 15 Abs 4 Satz 2 FAGG: Unterlässt der Unternehmer die
    Rücktrittsbelehrung (§ 4 Abs 1 Z 8), genießt der Verbraucher zweifachen Schutz:
    Fristverlängerung um 12 Monate (nach dem Kalender: mit einem 29. Februar dazwischen 380 statt 379 Tage) und keinerlei
    Wertersatzhaftung selbst bei Nutzung über die Prüfung hinaus. -/
theorem ohne_belehrung_zweifacher_schutz (k : FernabsatzKauf)
    (hr : hatRuecktrittsrecht k = true) (hb : k.ueberRuecktrittsrechtBelehrt = false)
    (nutzen : Bool) :
    ruecktrittsfristTage k ⟨2026, 11, 2⟩ = (379, 379) ∧
    ruecktrittsfristTage k ⟨2027, 3, 1⟩ = (380, 380) ∧
    wertersatzMoeglich k nutzen = false := by
  refine ⟨?_, ?_, ?_⟩
  · simp only [ruecktrittsfristTage, hr, hb]; decide
  · simp only [ruecktrittsfristTage, hr, hb]; decide
  · simp [wertersatzMoeglich, hb]

/-- § 11 Abs 1, § 18: Mit Belehrung sind es 14 Tage, ohne Rücktrittsrecht (vollständig erbrachte Dienstleistung, Erstabschluss fehlt) null. -/
theorem frist_mit_belehrung_und_ohne_recht :
    ruecktrittsfristTage ⟨true, .fernabsatz, true, false, .keine, true, true⟩ ⟨2027, 3, 1⟩ = (14, 14) ∧
    ruecktrittsfristTage ⟨true, .fernabsatz, false, false, .keine, true, true⟩ ⟨2027, 3, 1⟩ = (0, 0) := by
  decide

/-- Wortlaut von § 15 Abs 2 FAGG: Die Rücksendekosten hängen allein von der Kosteninformation
    (§ 4 Abs 1 Z 9) ab, nicht von der Rücktrittsbelehrung (§ 4 Abs 1 Z 8).
    * Ohne Kosteninformation, aber mit Rücktrittsbelehrung trägt der Verbraucher keine Rücksendekosten.
    * Mit Kosteninformation, aber ohne Rücktrittsbelehrung trägt er sie (sofern der Unternehmer sie
      nicht übernimmt). -/
theorem ruecksendekosten_unabhaengig_von_ruecktrittsbelehrung (k : FernabsatzKauf) :
    verbraucherTraegtRuecksendekosten
      { k with ueberRuecktrittsrechtBelehrt := true, ueberRuecksendekostenBelehrt := false } false = false ∧
    verbraucherTraegtRuecksendekosten
      { k with ueberRuecktrittsrechtBelehrt := false, ueberRuecksendekostenBelehrt := true } false = true := by
  simp [verbraucherTraegtRuecksendekosten]

/-- Befund zu § 18 Abs 4 FAGG: Bei einem unerbetenen Hausbesuch unter Druck (etwa nach 20 Uhr oder
    Sofortzahlung > 250 €) verliert der Unternehmer selbst die Ausnahmen für Maßanfertigung (Z 3)
    und entsiegelte Hygieneartikel (Z 5). -/
theorem unerbetener_besuch_bricht_ausnahme (k : FernabsatzKauf)
    (hv : k.verbraucher = true) (ho : k.ort = .ausserhalbGeschaeftsraeume)
    (he : k.erstabschluss = true) (hd : k.unerbetenerBesuchUnterDruck = true)
    (ha : k.ausnahme = .massanfertigung ∨ k.ausnahme = .hygieneEntsiegelt) :
    hatRuecktrittsrecht k = true := by
  rcases ha with h | h <;> simp [hatRuecktrittsrecht, ausnahmeGreift, hv, ho, he, hd, h]

/-- Befund (§ 18 Abs 1 Z 1 bis 11, Abs 2, 3): Jeder Tatbestand schließt das Recht aus, wenn seine Bedingung erfüllt ist. -/
theorem ausnahmen_greifen :
    [RuecktrittsAusnahme.dienstleistungVollstaendig true, .dienstleistungReparaturbesuch true, .finanzmarktPreis, .massanfertigung, .verderblich, .hygieneEntsiegelt, .vermischt,
      .alkoholTerminlieferung true, .softwareEntsiegelt, .zeitschrift false, .terminDienstleistung true, .digitalerInhalt true, .dringendeReparatur true true,
      .oeffentlicheVersteigerung].all (fun a => ausnahmeGreift ⟨true, .fernabsatz, true, false, a, true, true⟩) = true := by
  decide

/-- Befund (§ 18): Fehlt die Bedingung, greift die Ausnahme nicht: keine Zustimmung, keine alle Bedingungen beim Alkohol, Abonnement, kein Termin, keine ausdrückliche
    Aufforderung oder nicht verlangte Leistung bei der Reparatur. -/
theorem ausnahmen_ohne_bedingung :
    [RuecktrittsAusnahme.keine, .dienstleistungVollstaendig false, .dienstleistungReparaturbesuch false, .alkoholTerminlieferung false, .zeitschrift true,
      .terminDienstleistung false, .digitalerInhalt false, .dringendeReparatur false true, .dringendeReparatur true false].all
      (fun a => !ausnahmeGreift ⟨true, .fernabsatz, true, false, a, true, true⟩) = true := by
  decide

/-- Befund (§ 18 Abs 4): Unter Druck fallen genau Z 1 lit a, Z 2, Z 3 und Z 5 weg; Z 1 lit b, Z 4, Z 6 bis Z 11, Abs 2 und 3 bleiben. -/
theorem druck_nimmt_nur_bestimmte_ausnahmen :
    [RuecktrittsAusnahme.dienstleistungVollstaendig true, .finanzmarktPreis, .massanfertigung, .hygieneEntsiegelt].all
      (fun a => !ausnahmeGreift ⟨true, .ausserhalbGeschaeftsraeume, true, true, a, true, true⟩) = true ∧
    [RuecktrittsAusnahme.dienstleistungReparaturbesuch true, .verderblich, .vermischt, .alkoholTerminlieferung true, .softwareEntsiegelt, .zeitschrift false,
      .terminDienstleistung true, .digitalerInhalt true, .dringendeReparatur true true, .oeffentlicheVersteigerung].all
      (fun a => ausnahmeGreift ⟨true, .ausserhalbGeschaeftsraeume, true, true, a, true, true⟩) = true ∧
    ausnahmeGreift ⟨true, .fernabsatz, true, true, .massanfertigung, true, true⟩ = true := by
  decide

/-- Befund (§ 18 Abs 4, Grenzen): Ohne unerbetenen Besuch nie, sonst genügt einer der vier Umstände; bei Zahlung erst mehr als 250 €. -/
theorem druck_grenzen :
    unterDruck false true true 100000 true = false ∧ unterDruck true false false 25000 false = false ∧ unterDruck true false false 25001 false = true ∧
    unterDruck true true false 0 false = true ∧ unterDruck true false true 0 false = true ∧ unterDruck true false false 0 true = true ∧
    unterDruck true false false 0 false = false := by
  decide

/-- Rechtsprechung (OGH RS0131235, `ECLI:AT:OGH0002:2017:RS0131235`): Auf einem Messestand besteht
    kein FAGG-Rücktrittsrecht. -/
theorem messestand_kein_fagg_ruecktritt (k : FernabsatzKauf)
    (h : k.ort = .geschaeftsraumOderMessestand) :
    hatRuecktrittsrecht k = false := by
  simp [hatRuecktrittsrecht, h]

/-! ## Gewährleistung: VGG (inkl. Recht auf Reparatur 2026) vs. ABGB -/

/-- Art der gekauften Sache (beweglich/unbeweglich, neu/gebraucht, Kfz-Erstzulassung). -/
inductive Kaufgegenstand where
  | beweglicheNeuware
  | beweglicheGebrauchtware
  /-- Gebrauchtes Kraftfahrzeug; `monateSeitErstzulassung` zählt angefangene Monate seit dem Tag der ersten Zulassung
      (genau ein Jahr = 12, ein Tag mehr = 13), damit `12 < monate` dem „mehr als ein Jahr verstrichen“ des § 10 Abs 4
      VGG entspricht (mit Daten: `VGG.Frist.verkuerzungWirksam`; ganze Monate gäben für 12 Monate und einige Tage `false`
      statt `true`). -/
  | gebrauchtesKfz (monateSeitErstzulassung : Nat)
  | unbeweglicheSache
  deriving DecidableEq, Repr

/-- Gewährleistungsfrist in Monaten nach § 10 Abs 1, 2a, 4 VGG bzw. § 933 Abs 1 ABGB.
    `einmalVerbessert`: Gab es im Verbraucherkauf bereits eine Verbesserung nach § 12 Abs 2 VGG
    (§ 10 Abs 2a VGG, Fassung 2026: einmalige Verlängerung um 12 Monate)? Die Verlängerung gilt nur für Verträge nach dem
    30. September 2026 (§ 29 Abs 4 VGG); die Funktion kennt kein Vertragsdatum und rechnet immer die neue Fassung
    (mit Datum und beiden Fassungen: `VGG.Frist.fristMonate`).
    * @key 20011654/p10/abs1
    * @key 20011654/p10/abs2a
    * @key 10001622/p933/abs1 -/
def gewaehrleistungsfristMonate (verbrauchergeschaeft : Bool) (g : Kaufgegenstand)
    (einmalVerbessert : Bool) : Nat :=
  let basis :=
    match g with
    | .unbeweglicheSache => 36
    | _ => 24
  if verbrauchergeschaeft && g != .unbeweglicheSache && einmalVerbessert then
    basis + 12
  else
    basis

/-- Vermutungsfrist (Beweislastumkehr) in Monaten: 12 Monate im Verbraucherkauf (§ 11 Abs 1 VGG)
    vs. 6 Monate im Privat- und B2B-Kauf (§ 924 ABGB).
    * @key 20011654/p11/abs1 -/
def vermutungsfristMonate (verbrauchergeschaeft : Bool) (g : Kaufgegenstand) : Nat :=
  if verbrauchergeschaeft && g != .unbeweglicheSache then 12 else 6

/-- Ist eine vertragliche Verkürzung der Gewährleistungsfrist auf 1 Jahr (12 Monate) im
    Verbraucherkauf zulässig (§ 10 Abs 4 VGG, § 3 VGG, § 9 KSchG)?
    Nur bei gebrauchten Waren, nur wenn *im Einzelnen ausgehandelt* (nie per AGB!), und bei Kfz
    zusätzlich nur, wenn mehr als 12 Monate seit Erstzulassung verstrichen sind.
    * @key 20011654/p10/abs4 -/
def verkuerzungAuf1JahrZulaessig (g : Kaufgegenstand) (imEinzelnenAusgehandelt : Bool) : Bool :=
  if !imEinzelnenAusgehandelt then false
  else match g with
    | .beweglicheGebrauchtware => true
    | .gebrauchtesKfz monate => 12 < monate
    | _ => false

/-- Befund („Recht auf Reparatur“, § 10 Abs 2a VGG, 2026): Im Verbraucherkauf beweglicher Waren
    verlängert eine Verbesserung die Gewährleistungsfrist von 24 auf 36 Monate (aber nur einmal). -/
theorem verbesserung_verlaengert_einmal_auf_36 :
    gewaehrleistungsfristMonate true .beweglicheNeuware false = 24 ∧
    gewaehrleistungsfristMonate true .beweglicheNeuware true = 36 ∧
    gewaehrleistungsfristMonate false .beweglicheNeuware true = 24 := by
  decide

/-- Befund (§ 11 Abs 1 VGG vs. § 924 ABGB): Bei beweglichen Waren beträgt die Vermutungsfrist im
    Verbraucherkauf genau das Doppelte (12 Monate) gegenüber dem Privat- oder B2B-Kauf (6 Monate). -/
theorem vermutungsfrist_vgg_vs_abgb :
    vermutungsfristMonate true .beweglicheNeuware = 12 ∧
    vermutungsfristMonate false .beweglicheNeuware = 6 := by
  decide

/-- Befund (§ 10 Abs 4 VGG): In AGB (nicht im Einzelnen ausgehandelt) ist eine Verkürzung der
    Gewährleistungsfrist auf 1 Jahr bei *keinem* Kaufgegenstand wirksam — und bei einem maximal
    12 Monate alten Gebrauchtwagen nicht einmal im individuell ausgehandelten Einzelvertrag. -/
theorem gebraucht_verkuerzung_nie_in_agb (g : Kaufgegenstand) :
    verkuerzungAuf1JahrZulaessig g false = false ∧
    verkuerzungAuf1JahrZulaessig (.gebrauchtesKfz 12) true = false ∧
    verkuerzungAuf1JahrZulaessig (.gebrauchtesKfz 13) true = true := by
  cases g <;> simp [verkuerzungAuf1JahrZulaessig]

/-! ## Informationspflicht im Gewährleistungsfall (§ 12 Abs 2a VGG, 2026) -/

/-- Ablauf einer Abhilfe im Mangelfall nach § 12 Abs 2a VGG: Bevor der Unternehmer Abhilfe
    erbringt, hat er den Verbraucher über das Wahlrecht zwischen Verbesserung und Austausch sowie
    über die mögliche 1-Jahres-Verlängerung nach § 10 Abs 2a zu informieren. -/
structure AbhilfeAblauf where
  mangelAngezeigt : Bool
  vorAbhilfeUeberWahlrechtInformiert : Bool
  vorAbhilfeUeberVerlaengerungInformiert : Bool
  deriving DecidableEq, Repr

/-- Erfüllt der Unternehmer im konkreten Mangelfall seine Informationspflicht nach § 12 Abs 2a VGG?
    Vor Mängelanzeige entsteht diese Pflicht noch nicht.
    * @key 20011654/p12/abs2a -/
def abhilfeInformationspflichtErfuellt (a : AbhilfeAblauf) : Bool :=
  !a.mangelAngezeigt ||
  (a.vorAbhilfeUeberWahlrechtInformiert && a.vorAbhilfeUeberVerlaengerungInformiert)

/-- Wortlaut von § 12 Abs 2a VGG: Die Informationspflicht über Wahlrecht und 1-Jahres-Verlängerung
    entsteht erst im Mangelfall vor Erbringung der Abhilfe, nicht schon vorab. -/
theorem abhilfe_hinweis_im_mangelfall :
    abhilfeInformationspflichtErfuellt
      { mangelAngezeigt := false, vorAbhilfeUeberWahlrechtInformiert := false,
        vorAbhilfeUeberVerlaengerungInformiert := false } = true ∧
    abhilfeInformationspflichtErfuellt
      { mangelAngezeigt := true, vorAbhilfeUeberWahlrechtInformiert := true,
        vorAbhilfeUeberVerlaengerungInformiert := false } = false ∧
    abhilfeInformationspflichtErfuellt
      { mangelAngezeigt := true, vorAbhilfeUeberWahlrechtInformiert := true,
        vorAbhilfeUeberVerlaengerungInformiert := true } = true := by
  decide

/-! ## Zweistufige Dokumentenprüfung: Online-Shop-AGB (FAGG, VGG, KSchG, OGH) -/

/-- Strukturierte Darstellung der zentralen Klauseln von Online-Shop-AGB gegenüber Verbrauchern. -/
structure OnlineShopAGB where
  /-- Pflichtangabe 1 (§ 4 Abs 1 Z 8 FAGG): Enthält der Shop eine klare Rücktrittsbelehrung (14 Tage)? -/
  hatRuecktrittsbelehrung : Bool
  /-- Pflichtangabe 2 (§ 4 Abs 1 Z 9, § 15 Abs 2 FAGG): Klare Information darüber, wer Rücksendekosten trägt? -/
  regeltRuecksendekosten : Bool
  /-- Gewährte Rücktrittsfrist in Tagen (muss ≥ 14 sein, § 11 Abs 1 FAGG). -/
  ruecktrittsfristTage : Nat
  /-- Rückzahlungsfrist des Unternehmers in Tagen (muss ≤ 14 sein, § 14 Abs 1 FAGG). -/
  rueckzahlungsfristTage : Nat
  /-- Erstattet der Shop nur als Gutschein statt über dasselbe Zahlungsmittel (§ 14 Abs 1 FAGG)? -/
  erstattungNurAlsGutschein : Bool
  /-- Verlangt der Shop eine Bearbeitungs- oder Wiedereinlagerungsgebühr bei Rücktritt (§ 15 Abs 5)? -/
  bearbeitungsgebuehrBeiRuecktritt : Bool
  /-- Macht der Shop das Rücktrittsrecht von ungeöffneter Originalverpackung abhängig (unzulässig)? -/
  originalverpackungZwingend : Bool
  /-- Schließt der Shop die Gewährleistung aus oder verkürzt sie per AGB (z. B. auf 1 Jahr, § 3 VGG,
      § 10 Abs 4 VGG, § 9 KSchG, OGH RS0065562)? -/
  gewaehrleistungVerkuerztOderAusgeschlossen : Bool
  /-- Beschränkt der Shop das Wahlrecht des Verbrauchers nach § 12 Abs 2 VGG (z. B. „nur Reparatur“)? -/
  wahlrechtEingeschraenkt : Bool
  /-- Schließt der Shop das Rücktrittsrecht pauschal mit der Begründung „ausreichende Produktinfos“
      aus (OGH RS0135514)? -/
  ruecktrittWegenProduktinfoAusgeschlossen : Bool
  deriving DecidableEq, Repr

/-- Konkreter Mangel in Online-Shop-AGB. -/
inductive AgbMangel where
  | fehltRuecktrittsbelehrung
  | fehltRuecksendekostenRegelung
  | ruecktrittsfristZuKurz
  | rueckzahlungsfristZuLang
  | gutscheinZwangUnzulaessig
  | bearbeitungsgebuehrUnzulaessig
  | originalverpackungUnzulaessig
  | gewaehrleistungUnzulaessigBeschraenkt
  | wahlrechtUnzulaessigEingeschraenkt
  | ruecktrittAusschlussWegenInfoUnzulaessig
  deriving DecidableEq, Repr

/-- Stufe 1: Pflichtinhalte / vorvertragliche Informationspflichten der Online-Shop-AGB (§ 4 Abs 1
    Z 8 und Z 9 FAGG). Die Informationspflicht nach § 12 Abs 2a VGG entsteht erst im Mangelfall. -/
def fehlendePflichtinhalte (a : OnlineShopAGB) : List AgbMangel :=
  (if !a.hatRuecktrittsbelehrung then [.fehltRuecktrittsbelehrung] else []) ++
  (if !a.regeltRuecksendekosten then [.fehltRuecksendekostenRegelung] else [])

/-- Stufe 2: Rechtskonformität gegen zwingendes FAGG, VGG, KSchG und OGH-Rechtsprechung. -/
def rechtsverstoesse (a : OnlineShopAGB) : List AgbMangel :=
  (if a.ruecktrittsfristTage < 14 then [.ruecktrittsfristZuKurz] else []) ++
  (if 14 < a.rueckzahlungsfristTage then [.rueckzahlungsfristZuLang] else []) ++
  (if a.erstattungNurAlsGutschein then [.gutscheinZwangUnzulaessig] else []) ++
  (if a.bearbeitungsgebuehrBeiRuecktritt then [.bearbeitungsgebuehrUnzulaessig] else []) ++
  (if a.originalverpackungZwingend then [.originalverpackungUnzulaessig] else []) ++
  (if a.gewaehrleistungVerkuerztOderAusgeschlossen then [.gewaehrleistungUnzulaessigBeschraenkt] else []) ++
  (if a.wahlrechtEingeschraenkt then [.wahlrechtUnzulaessigEingeschraenkt] else []) ++
  (if a.ruecktrittWegenProduktinfoAusgeschlossen then [.ruecktrittAusschlussWegenInfoUnzulaessig] else [])

/-- Gesamtprüfung: alle Mängel beider Stufen. -/
def pruefeAGB (a : OnlineShopAGB) : List AgbMangel :=
  fehlendePflichtinhalte a ++ rechtsverstoesse a

/-- Sind die Online-Shop-AGB vollständig und rechtskonform? -/
def zulaessig (a : OnlineShopAGB) : Bool :=
  (pruefeAGB a).isEmpty

/-- Rechtsprechung (OGH RS0065562, `ECLI:AT:OGH0002:1982:RS0065562` & § 3 VGG): Eine AGB-Klausel,
    die Gewährleistungsrechte ausschließt oder verkürzt, ist nie zulässig. -/
theorem gewaehrleistungsausschluss_nie_zulaessig (a : OnlineShopAGB)
    (h : a.gewaehrleistungVerkuerztOderAusgeschlossen = true) :
    .gewaehrleistungUnzulaessigBeschraenkt ∈ pruefeAGB a ∧ zulaessig a = false := by
  have hmem : .gewaehrleistungUnzulaessigBeschraenkt ∈ pruefeAGB a := by
    simp [pruefeAGB, rechtsverstoesse, h]
  refine ⟨hmem, ?_⟩
  unfold zulaessig
  cases hp : pruefeAGB a with
  | nil => simp [hp] at hmem
  | cons _ _ => rfl

/-- Rechtsprechung (OGH RS0135514, `ECLI:AT:OGH0002:2025:RS0135514`): Der pauschale Ausschluss des
    Rücktrittsrechts wegen ausführlicher Produktinformationen ist nie zulässig. -/
theorem produktinfo_schliesst_ruecktritt_nicht_aus (a : OnlineShopAGB)
    (h : a.ruecktrittWegenProduktinfoAusgeschlossen = true) :
    .ruecktrittAusschlussWegenInfoUnzulaessig ∈ pruefeAGB a ∧ zulaessig a = false := by
  have hmem : .ruecktrittAusschlussWegenInfoUnzulaessig ∈ pruefeAGB a := by
    simp [pruefeAGB, rechtsverstoesse, h]
  refine ⟨hmem, ?_⟩
  unfold zulaessig
  cases hp : pruefeAGB a with
  | nil => simp [hp] at hmem
  | cons _ _ => rfl

end AustrianLawLean.FAGG.Verbraucherkauf
