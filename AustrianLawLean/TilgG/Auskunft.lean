import AustrianLawLean.TilgG.Tilgungsfrist

/-!
# Beschränkung der Auskunft und Strafregisterbescheinigung (§§ 1, 6 TilgG; §§ 9, 10 StRegG)

Fassung: RIS, geltende Fassung am 5. Dezember 2026. Tilgungsgesetz 1972, Gesetzesnummer 10002226:
§ 1 (`NOR40270719`), § 6 (`NOR40272233`). Strafregistergesetz 1968, Gesetzesnummer 10002116: § 9
(`NOR40217827`), § 10 (`NOR40270701`).

Zitate:
* **§ 1 Abs 4 und 5 TilgG:** „(4) Ist eine Verurteilung getilgt, so gilt der Verurteilte fortan als
  gerichtlich unbescholten, soweit dem nicht eine andere noch ungetilgte Verurteilung entgegensteht. Er
  ist nicht verpflichtet, die getilgte Verurteilung anzugeben. (5) Eine getilgte Verurteilung darf
  weder in Strafregisterauskünfte und in Strafregisterbescheinigungen aufgenommen, noch darin auf
  irgendeine Art ersichtlich gemacht werden. Dies gilt nicht für Auskünfte gemäß §§ 9b und10a
  Strafregistergesetz.“
* **§ 6 Abs 1 TilgG** (Auszug): „Schon vor der Tilgung darf über Verurteilungen aus dem Strafregister
  bei Vorliegen der in den Abs. 2 und 3 genannten Voraussetzungen lediglich Auskunft erteilt werden 1.
  den Gerichten, Staatsanwaltschaften, Sicherheitsbehörden und Sicherheitsdienststellen zum Zwecke
  eines gerichtlichen Straf- oder Unterbringungsverfahrens gegen den Verurteilten […], 1a. den
  Finanzstrafbehörden zum Zwecke eines verwaltungsbehördlichen Finanzstrafverfahrens gegen den
  Verurteilten […], 1b. den Gerichten zum Zweck eines gerichtlichen Verfahrens, das dem Wohl von
  schutzberechtigten Personen dient […], 2. in einem Gnadenverfahren des Verurteilten […], 2a. den zur
  Einleitung und Durchführung des Strafvollzuges zuständigen Anstalten […], 3. den Behörden nach § 18
  Abs. 2 des Waffengesetzes 1996 zum Zwecke der Vollziehung dieser Bestimmung sowie den
  Sicherheitsbehörden zum Zwecke der Überprüfung der in den waffenrechtlichen und
  sprengmittelrechtlichen Vorschriften geforderten Verlässlichkeit oder der in den luftfahrtrechtlichen
  Vorschriften und den Vorschriften über die Resilienz kritischer Einrichtungen geforderten
  Zuverlässigkeit, 4. den Sicherheitsbehörden zum Zwecke der Mitwirkung an der Vollziehung der
  gewerberechtlichen Bestimmungen über Waffengewerbe, Erzeugung von pyrotechnischen Artikeln sowie von
  Zündmitteln und sonstigen Sprengmitteln, die nicht dem Schieß- und Sprengmittelgesetz unterliegen,
  und Handel mit diesen Erzeugnissen, Sprengungsunternehmen, Herstellung von Arzneimitteln und
  Großhandel mit Arzneimitteln, Pfandleiher, Berufsdetektive, Bewachungsgewerbe und Errichtung von
  Alarmanlagen, 5. den Sicherheitsbehörden zur Durchführung einer Sicherheitsüberprüfung (§ 55 des
  Sicherheitspolizeigesetzes), […] 7. den Passbehörden, den Staatsbürgerschaftsbehörden, den
  Fremdenpolizeibehörden, dem Bundesamt für Fremdenwesen und Asyl, dem Asylgerichtshof und den mit der
  Erteilung, Versagung und Entziehung von Aufenthaltstiteln befassten Behörden zur Durchführung von
  Verfahren nach dem Passgesetz 1992, dem Staatsbürgerschaftsgesetz 1985, dem Fremdenpolizeigesetz
  2005, dem Asylgesetz 2005 und dem Niederlassungs- und Aufenthaltsgesetz, 8. den Kinder- und
  Jugendhilfeträgern, soweit dies zur Vermeidung oder zur Abwehr einer konkreten von einer bestimmten
  Person ausgehenden Gefährdung eines bestimmten minderjährigen Kindes erforderlich ist, 9. Vereinen
  und Einrichtungen gemäß § 220b StGB, soweit dies zur Vermeidung oder zur Abwehr einer konkreten von
  einer bestimmten Person ausgehenden Gefährdung einer bestimmten wehrlosen Person (§ 220b StGB)
  erforderlich ist.“ (Z 6 und 6a: militärische Abwehr, Staatsschutz.)
* **§ 6 Abs 2 TilgG:** „Die Beschränkung nach Abs. 1 tritt sofort mit Rechtskraft des Urteils ein,
  wenn 1. keine strengere Strafe als eine höchstens dreimonatige Freiheitsstrafe verhängt worden ist,
  2. die Verurteilung nur wegen Straftaten erfolgt ist, die vor Vollendung des einundzwanzigsten
  Lebensjahres begangen wurden, und keine strengere Strafe als eine höchstens sechsmonatige
  Freiheitsstrafe verhängt worden ist, oder 3. auf strafrechtliche Unterbringung in einem
  forensisch-therapeutischen Zentrum nach § 21 Abs. 1 des Strafgesetzbuches erkannt worden ist. Bei
  Geldstrafen ist die Ersatzfreiheitsstrafe maßgebend, bei Verhängung einer Freiheitsstrafe und einer
  Geldstrafe sind Freiheitsstrafe und Ersatzfreiheitsstrafe zusammenzuzählen. Dabei ist ein Monat
  dreißig Tagen gleichzuhalten.“
* **§ 6 Abs 3 TilgG:** „Übersteigt in den Fällen des Abs. 2 das Ausmaß der Freiheitsstrafe, der
  Ersatzfreiheitsstrafe oder deren Summe drei Monate (Z. 1), nicht aber sechs Monate, oder sechs
  Monate (Z. 2), nicht aber ein Jahr, so tritt die Beschränkung nach Abs. 1 erst ein, wenn seit dem
  Beginn der Tilgungsfrist, im Fall einer Strafe, die ganz oder zum Teil bedingt nachgesehen oder aus
  der der Verurteilte bedingt entlassen worden ist, aber seit Rechtskraft der bedingten Nachsicht oder
  dem Zeitpunkt der bedingten Entlassung drei Jahre verstrichen sind.“
* **§ 6 Abs 4 und 5 TilgG:** „(4) Ist über Verurteilungen nur beschränkte Auskunft zu erteilen, so
  dürfen sie außer für die im Abs. 1 bezeichneten Zwecke in Auskünfte aus dem Strafregister und in
  Strafregisterbescheinigungen nicht aufgenommen oder darin sonst in irgendeiner Art ersichtlich
  gemacht werden. (5) Der Verurteilte ist außerhalb der in Abs. 1 Z 1 bis 3 , 5 und 6a genannten
  Verfahren nicht verpflichtet, die Verurteilung anzugeben.“
* **§ 6 Abs 6 TilgG:** „Urteile, in denen auf strafrechtliche Unterbringung in einem
  forensisch-therapeutischen Zentrum nach § 21 Abs. 1 des Strafgesetzbuches erkannt worden ist,
  unterliegen der Beschränkung der Auskunft auch dann, wenn über andere Verurteilungen unbeschränkt
  Auskunft zu erteilen ist. Ist jemand sonst mehrmals verurteilt worden, so sind die Bestimmungen der
  Abs. 1 bis 4 nur anzuwenden, wenn für jede der Verurteilungen die Voraussetzungen des Abs. 2 oder 3
  erfüllt sind und die Zahl der Verurteilungen vier und die Summe der Freiheitsstrafen und
  Ersatzfreiheitsstrafen neun Monate, wenn es sich aber um Verurteilungen nur wegen Straftaten handelt,
  die vor Vollendung des einundzwanzigsten Lebensjahres begangen wurden, achtzehn Monate nicht
  übersteigt.“
* **§ 10 Abs 1 StRegG** (Auszug): „Die Bürgermeister, im Gebiet einer Gemeinde, für das die
  Landespolizeidirektion zugleich Sicherheitsbehörde erster Instanz ist, die Landespolizeidirektion,
  sowie die österreichischen Vertretungsbehörden im Ausland haben auf Antrag auf Grund der bei der
  Landespolizeidirektion Wien gesammelten Unterlagen Bescheinigungen über die im Strafregister
  enthaltenen Verurteilungen des Antragstellers mit Ausnahme von Daten gemäß § 2 Abs. 1 Z 7, 7a, 8 und
  Z 9 oder darüber auszustellen, daß das Strafregister keine solche Verurteilung enthält
  (Strafregisterbescheinigungen).“ Hier steht im Gesetz „daß“ nach alter Rechtschreibung; das Modell
  nennt nur den Inhalt.
* **§ 10 Abs 1a StRegG** (Auszug): „Über besonderen Antrag ist eine mit „Strafregisterbescheinigung
  Kinder- und Jugendfürsorge“ bezeichnete Bescheinigung über sämtliche gemäß § 2 Abs. 1a
  gekennzeichneten Verurteilungen des Antragstellers […] auszustellen. Für diese
  Strafregisterbescheinigung gelten die Auskunftsbeschränkungen des § 6 des Tilgungsgesetzes 1972,
  BGBl. Nr. 68, nicht.“ (Abs 1c „Pflege und Betreuung“ und Abs 1e „terroristische und
  staatsfeindliche Strafsachen“ ebenso.)
* **§ 10 Abs 3 StRegG:** „Der Antrag ist abzulehnen, wenn sich der Antragsteller über seine Person
  nicht auszuweisen vermag. Der Antrag ist weiters abzulehnen, wenn nach dem Antragsteller zum Zwecke
  der Aufenthaltsermittlung, Verhaftung oder Festnahme gefahndet wird.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "TilgG §1"` und `"TilgG §6"` bei `Vwgh`, `"StRegG §10"` bei `Vwgh`. Wörtlich
im Rechtssatz stehen (VwGH 28.1.1998, 96/01/0985, ECLI:AT:VWGH:1998:1996010985.X02): Der Verurteilte
ist nach § 6 Abs 5 TilgG nicht verpflichtet, Verurteilungen, die von der Beschränkung der Auskunft
umfasst sind, außerhalb der in § 6 Abs 1 Z 1 bis 3 genannten Verfahren bekanntzugeben; das Verfahren
zur Verleihung der Staatsbürgerschaft ist in § 6 Abs 1 Z 1 bis 3 nicht genannt. Das Modell setzt das
als `Empfaenger.mussAngeben` um (die Einordnung des Staatsbürgerschaftsverfahrens unter Z 7, nicht Z
1 bis 3, entspricht dem Rechtssatz). Der Rechtssatz betrifft die Fassung vor BGBl. I Nr. 65/2025
(Abs 5 nannte nur „Z 1 bis 3“). Zu den Verweisen der heutigen Fassung („Z 1 bis 3, 5 und 6a“) gibt es
keine Entscheidung (`ris.py judikatur "TilgG 1972 §6"`, Vwgh, und `"TilgG §6"`). Materialien: Der
Ausschussbericht 215 BlgNR XXVIII. GP (https://www.parlament.gv.at/dokument/XXVIII/I/215/fname_1714130.pdf,
„Zu Z 4 (§ 6 Abs. 5 Tilgungsgesetz 1972)“) sagt: „Es wird vorgeschlagen, dass
Personen, die einer Sicherheitsüberprüfung nach § 55 SPG (§ 2 Abs. 1 Z 5 Tilgungsgesetz 1972) oder einer
Vertrauenswürdigkeitsprüfung nach § 2a SNG (§ 2 Abs. 1 Z 6a Tilgungsgesetz 1972) unterzogen werden,
verpflichtet sein sollen, Verurteilungen, die den Auskunftsbeschränkungen des § 6 Abs. 2
Tilgungsgesetz 1972 unterliegen, von sich aus offen zu legen.“ (die Verweise „§ 2 Abs. 1“ stehen so in
den Materialien; gemeint ist § 6 Abs 1). Z 6 und die Buchstabenziffern 1a, 1b, 2a kommen dort nicht
vor. Zur Wirkung der Tilgung siehe `TilgG/Anschluss.lean`.

## Befunde

* **Getilgt heißt nie in der Auskunft (`getilgt_nie_in_auskunft`,
  `getilgt_nie_in_bescheinigung`):** § 1 Abs 5 gilt für jede Auskunft und jede Bescheinigung des
  Modells; die Ausnahme für §§ 9b und 10a StRegG ist nicht modelliert.
* **Beschränkt ist nicht getilgt (`waffenbehoerde_sieht_beschraenktes`,
  `sonstige_sieht_nichts_beschraenktes`):** Eine beschränkt auskunftspflichtige, aber noch nicht
  getilgte Verurteilung sieht die Behörde nach § 6 Abs 1 Z 3 (Verlässlichkeitsprüfung), jede andere
  Stelle, die nicht in § 6 Abs 1 aufgezählt ist, nicht.
* **Sofort beschränkt (`kleine_strafe_sofort_beschraenkt`):** Bis zu drei Monaten (90 Tage) Freiheits-
  und Ersatzfreiheitsstrafe ist die Auskunft ab der Rechtskraft beschränkt (§ 6 Abs 2 Z 1).
* **Die Beschränkung läuft nur vorwärts (`beschraenktBei_monoton`).**
* **Besondere Bescheinigungen ignorieren § 6 (`besondere_bescheinigung_ignoriert_beschraenkung`):**
  Nach § 10 Abs 1a, 1c und 1e StRegG zeigen sie auch beschränkt auskunftspflichtige Verurteilungen,
  sofern sie gekennzeichnet sind; getilgte nie.
* **Bei mehreren Verurteilungen alles oder nichts (Abs 6 Satz 2, `alles_oder_nichts`):** Eine einzige Verurteilung, die die
  Voraussetzungen des Abs 2 und 3 verfehlt, hebt die Beschränkung für alle auf (`alles_oder_nichts`).

**Annahmen:** (1) Zeitpunkte in Monaten, Strafen in Tagen (siehe `TilgG/Tilgungsfrist.lean`).
(2) Die Wendung „in den Fällen des Abs. 2“ in § 6 Abs 3 ist so gelesen: Z 1 mit
mehr als 90 und höchstens 180 Tagen, Z 2 (Taten vor 21) mit mehr als 180 und höchstens 360 Tagen.
(3) „Voraussetzungen des Abs. 2 oder 3“ in Abs 6 Satz 2 heißt: für jede Verurteilung ist die
Beschränkung nach Abs 2 oder 3 zum betrachteten Monat bereits eingetreten (Lesart; keine
Rechtsprechung gefunden). (4) Der Maßstab „Summe der Freiheitsstrafen und Ersatzfreiheitsstrafen“ in
Abs 6 Satz 2 zählt alle noch nicht getilgten Verurteilungen ohne Unterbringung; neun Monate sind 270,
achtzehn 540 Tage. (5) Die Z 4 des Abs 1 umfasst nur die dort aufgezählten Gewerbe; die allgemeine
Gewerbebehörde ist deshalb nicht erfasst (Anwendung des Wortlauts „lediglich“). (6) Z 6 (militärische
Abwehr) steht nicht in der Aufzählung des Abs 5 („Z 1 bis 3, 5 und 6a“), Z 6a schon: Das Modell folgt
dem Wortlaut (`abwehrZ6` keine Pflicht, `staatsschutzZ6a` Pflicht). Die Materialien nennen nur Z 5 und
Z 6a und schweigen zu Z 6; die Annahme beruht auf dem Wortlaut, nicht auf dem Schweigen. Ob „Z 1 bis 3“
auch die Ziffern 1a, 1b und 2a umfasst, ist ungeklärt (`none`, Issue 75). **Offene Lesart:** In der
österreichischen Gesetzessprache sind eingefügte Ziffern (1a, 1b, 2a) üblicherweise in einem Verweis „Z 1
bis 3“ eingeschlossen; das spräche für `some true`. Belegt ist das für Abs 5 nicht, das Modell bleibt bei
`none`. Issue 75, teilweise (Normgeschichte, RIS `ris.py "Tilgungsgesetz 1972" § 6 --datum …`,
Stand 10. 12. 2026): Z 1a steht in § 6 Abs 1 schon in der Fassung vom 1. 6. 1998, nicht aber in
der vom 1. 1. 1998; Z 2a in der Fassung vom 1. 1. 2006, nicht aber vom 1. 1. 2004; Z 1b in der
Fassung vom 1. 1. 2010, nicht aber vom 1. 1. 2008. Abs 5 lautete in allen diesen Fassungen weiter
„Abs. 1 Z. 1 bis 3“ bzw. „Abs. 1 Z 1 bis 3“, ohne dass die Verweisung bei einer Einfügung geändert
wurde; erst BGBl. I Nr. 65/2025 hat sie auf „Z 1 bis 3, 5 und 6a“ erweitert. Das entscheidet die
Frage nicht (ein Verweis „1 bis 3“ kann die eingefügten Ziffern einschließen oder nicht), sagt aber,
dass der Gesetzgeber 2025 den Verweis neu gefasst hat, ohne die Buchstabenziffern zu erwähnen. Die
Legistischen Richtlinien 1990 des Bundeskanzleramts waren aus dieser Sitzung nicht erreichbar
(Host gesperrt). Abgefragt (Issue 75, Stand 10. 12. 2026): OGD-API Judikatur Vwgh, Justiz, Vfgh mit
„Tilgungsgesetz“ und „nicht verpflichtet“ bzw. „Abs. 1 Z 1 bis 3“ ohne Treffer; Bvwg und Lvwg
mit Treffern ohne Aussage zu § 6 Abs 5 (BVwG 22. 10. 2025, W602 1216636-2; 8. 5. 2020, W101
2134867-1; 17. 4. 2019, W108 2208999-1 betreffen Tilgung und § 6 Abs 2 bis 3, nicht Abs 5).

## Nicht modelliert

* Die Ausnahme für Auskünfte nach §§ 9b und 10a StRegG (§ 1 Abs 5 Satz 2), die Art der Daten, die die
  Bescheinigung nach § 10 Abs 1 nie enthält (§ 2 Abs 1 Z 7, 7a, 8, 9), die Kennzeichnung nach § 2 Abs 1a
  und 1b (hier ein Parameter), die Bescheinigung nach § 10 Abs 1c (wie 1a behandelt), Behördenauskünfte
  im Einzelnen (§ 9 StRegG Abs 1 Z 2 bis 4: Ausland, Kinder- und Jugendhilfe), Datenschutzauskunft
  nach Art 15 DSGVO (§ 10 Abs 4), Zuständigkeit und Gebühren.
* § 6 Abs 1 Z 6 und 6a im Einzelnen (nur als Empfängerarten), der Fall mehrerer Verurteilungen mit
  Unterbringung (§ 4 Abs 4), die Rückwirkung der Neufassungen (§ 9 Abs 1a bis 1p).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.TilgG.Auskunft

open Tilgungsfrist

/-- Empfänger einer Auskunft aus dem Strafregister nach § 6 Abs 1 TilgG. -/
inductive Empfaenger where
  /-- Z 1: Gerichte, Staatsanwaltschaften, Sicherheitsbehörden für ein gerichtliches Straf- oder
      Unterbringungsverfahren. -/
  | gerichtsverfahrenZ1
  /-- Z 1a: Finanzstrafbehörden für ein Finanzstrafverfahren. -/
  | finanzstrafZ1a
  /-- Z 1b: Gerichte für Verfahren zum Wohl schutzberechtigter Personen. -/
  | schutzberechtigteZ1b
  /-- Z 2: Gnadenverfahren. -/
  | gnadeZ2
  /-- Z 2a: Strafvollzugsanstalten (Klassifizierung). -/
  | vollzugZ2a
  /-- Z 3: Waffenbehörden und Sicherheitsbehörden (Verlässlichkeit, Zuverlässigkeit). -/
  | waffenZ3
  /-- Z 4: Sicherheitsbehörden bei den aufgezählten Gewerben (Waffengewerbe, Sprengmittel, Pfandleiher,
      Berufsdetektive, Bewachung, Alarmanlagen u. a.). Die allgemeine Gewerbebehörde ist nicht
      gemeint. -/
  | gewerbeSicherheitZ4
  /-- Z 5: Sicherheitsüberprüfung nach § 55 SPG. -/
  | sicherheitsueberpruefungZ5
  /-- Z 6: militärische Abwehr (Verlässlichkeitsprüfung nach § 23 MBG). -/
  | abwehrZ6
  /-- Z 6a: Staatsschutz und Nachrichtendienst (§ 1 Abs 2 und § 2a SNG). -/
  | staatsschutzZ6a
  /-- Z 7: Pass-, Staatsbürgerschafts-, Fremden- und Niederlassungsbehörden. -/
  | passStaatsbuergerFremdeZ7
  /-- Z 8: Kinder- und Jugendhilfeträger bei konkreter Gefährdung. -/
  | jugendhilfeZ8
  /-- Z 9: Vereine und Einrichtungen nach § 220b StGB bei konkreter Gefährdung. -/
  | vereineZ9
  /-- Jede andere Stelle (etwa private Arbeitgeber, die allgemeine Gewerbebehörde): nicht in Abs 1
      genannt. -/
  | sonstige
  deriving DecidableEq, Repr

/-- § 6 Abs 1: Darf diesem Empfänger über eine beschränkt auskunftspflichtige Verurteilung Auskunft
    erteilt werden? Bei Z 8 und 9 nur, soweit es zur Abwehr einer konkreten Gefährdung erforderlich
    ist (`gefaehrdung`). -/
def Empfaenger.beschraenktErlaubt (e : Empfaenger) (gefaehrdung : Bool) : Bool :=
  match e with
  | .sonstige => false
  | .jugendhilfeZ8 => gefaehrdung
  | .vereineZ9 => gefaehrdung
  | _ => true

/-- § 6 Abs 5: Muss der Verurteilte eine beschränkt auskunftspflichtige Verurteilung in diesem
    Verfahren angeben? Ja in den Verfahren der Z 1 bis 3, 5 und 6a. Z 6 steht nicht in der Aufzählung:
    dort besteht keine Pflicht (`some false`; Wortlaut, siehe Annahme 6). `none`, wo die Zahl mit
    Buchstaben („1 bis 3“ umfasst Z 1a, 1b, 2a?) im Wortlaut nicht eindeutig zuordenbar ist (Issue 75,
    offen); sonst nein. -/
def Empfaenger.mussAngeben (e : Empfaenger) : Option Bool :=
  match e with
  | .gerichtsverfahrenZ1 => some true
  | .gnadeZ2 => some true
  | .waffenZ3 => some true
  | .sicherheitsueberpruefungZ5 => some true
  | .abwehrZ6 => some false
  | .staatsschutzZ6a => some true
  | .finanzstrafZ1a => none
  | .schutzberechtigteZ1b => none
  | .vollzugZ2a => none
  | _ => some false

/-- § 6 Abs 2 Z 1 bis 3: Die Beschränkung tritt sofort mit Rechtskraft ein. Freiheits- und
    Ersatzfreiheitsstrafe zusammen höchstens 90 Tage (Z 1); nur Taten vor 21 und höchstens 180 Tage
    (Z 2); Unterbringung (Z 3). -/
def abs2 (v : Verurteilung) : Bool :=
  decide (freiheitUndErsatz v ≤ 90) ||
    (v.nurTatenVor21 && decide (freiheitUndErsatz v ≤ 180)) || v.unterbringung

/-- § 6 Abs 3: Mehr als drei, aber höchstens sechs Monate (Z 1) bzw. bei Taten vor 21 mehr als sechs,
    aber höchstens zwölf Monate (Z 2): die Beschränkung tritt erst später ein (Annahme 2). -/
def abs3 (v : Verurteilung) : Bool :=
  (decide (90 < freiheitUndErsatz v) && decide (freiheitUndErsatz v ≤ 180)) ||
    (v.nurTatenVor21 && decide (180 < freiheitUndErsatz v) && decide (freiheitUndErsatz v ≤ 360))

/-- Zeitpunkt, ab dem die Auskunft über eine einzelne Verurteilung beschränkt ist. -/
inductive Beschraenkungsbeginn where
  /-- Nach Abs 2 und 3 nie beschränkt. -/
  | niemals
  /-- Ab dem angegebenen Monat. -/
  | ab (monat : Nat)
  /-- Abs 3: Der Beginn der Tilgungsfrist steht noch nicht fest. -/
  | unbestimmt
  deriving DecidableEq, Repr

/-- § 6 Abs 2 und 3: Beschränkung der Auskunft über die einzelne Verurteilung. Nach Abs 2 sofort mit
    der Rechtskraft; nach Abs 3 drei Jahre (36 Monate) ab dem Beginn der Tilgungsfrist, bei bedingter
    Nachsicht oder bedingter Entlassung ab deren Rechtskraft bzw. Zeitpunkt. -/
def beschraenkungsbeginn (v : Verurteilung) : Beschraenkungsbeginn :=
  if abs2 v then .ab v.rechtskraft
  else if abs3 v then
    match v.bedingtAb with
    | some m => .ab (m + 36)
    | none =>
      match beginn v with
      | some b => .ab (b + 36)
      | none => .unbestimmt
  else .niemals

/-- Die einzelne Verurteilung ist im Monat `jetzt` nach Abs 2 oder 3 beschränkt. -/
def beschraenktBei (jetzt : Nat) (v : Verurteilung) : Bool :=
  match beschraenkungsbeginn v with
  | .ab m => decide (m ≤ jetzt)
  | _ => false

/-- Noch nicht getilgte Verurteilungen im Register (§ 1 Abs 1: getilgte sind nicht mehr darin). -/
def imRegister (jetzt : Nat) (vs : List Verurteilung) : List Verurteilung :=
  vs.filter (fun w => !getilgt jetzt vs w)

/-- § 6 Abs 6: Ist die Auskunft über `v` im Monat `jetzt` beschränkt, wenn `vs` alle Verurteilungen
    der Person sind? Unterbringung stets (Satz 1); sonst bei mehreren nur, wenn jede beschränkt ist,
    höchstens vier vorliegen und die Summe höchstens neun Monate (270 Tage), bei nur Taten vor 21
    achtzehn Monate (540 Tage) beträgt (Satz 2). -/
def beschraenktImRegister (jetzt : Nat) (vs : List Verurteilung) (v : Verurteilung) : Bool :=
  if v.unterbringung then beschraenktBei jetzt v
  else
    let rest := (imRegister jetzt vs).filter (fun w => !w.unterbringung)
    if rest.length ≤ 1 then beschraenktBei jetzt v
    else
      rest.all (beschraenktBei jetzt) && decide (rest.length ≤ 4) &&
        decide ((rest.map freiheitUndErsatz).foldl (· + ·) 0 ≤
          (if rest.all (·.nurTatenVor21) then 540 else 270))

/-- § 1 Abs 5 und § 6 Abs 1 und 4: Erscheint `v` in der Strafregisterauskunft für den Empfänger `e`? Nie,
    wenn getilgt; wenn beschränkt, nur für die Empfänger des Abs 1. -/
def inAuskunft (jetzt : Nat) (vs : List Verurteilung) (v : Verurteilung) (e : Empfaenger)
    (gefaehrdung : Bool := false) : Bool :=
  !getilgt jetzt vs v &&
    (!beschraenktImRegister jetzt vs v || e.beschraenktErlaubt gefaehrdung)

/-- Art der Strafregisterbescheinigung (§ 10 Abs 1, 1a, 1c, 1e StRegG). -/
inductive Art where
  /-- Abs 1: allgemeine Bescheinigung. -/
  | normal
  /-- Abs 1a: Kinder- und Jugendfürsorge. -/
  | kinderJugend
  /-- Abs 1c: Pflege und Betreuung. -/
  | pflege
  /-- Abs 1e: terroristische und staatsfeindliche Strafsachen. -/
  | terror
  deriving DecidableEq, Repr

/-- Eine Verurteilung samt der Kennzeichnung nach § 2 Abs 1a bzw. 1b StRegG, die die besondere
    Bescheinigung verlangt. -/
structure Eintrag where
  verurteilung : Verurteilung
  gekennzeichnet : Bool := false
  deriving DecidableEq, Repr

/-- Ergebnis eines Antrags auf Strafregisterbescheinigung. Ehrlich: „abgelehnt“ ist nicht „keine
    Verurteilung“. -/
inductive Ergebnis where
  /-- § 10 Abs 3 StRegG: nicht ausgewiesen oder gefahndet. -/
  | abgelehnt
  /-- „darüber …, daß das Strafregister keine solche Verurteilung enthält“. -/
  | keineVerurteilung
  /-- Die Bescheinigung nennt so viele Verurteilungen. -/
  | eintraege (anzahl : Nat)
  deriving DecidableEq, Repr

/-- § 10 StRegG mit § 1 Abs 5 und § 6 Abs 4 TilgG: Erscheint die Verurteilung in der Bescheinigung?
    Nie, wenn getilgt. Die allgemeine Bescheinigung zeigt keine beschränkt auskunftspflichtige; die
    besonderen (Abs 1a, 1c, 1e) gelten ohne § 6, aber nur für gekennzeichnete Verurteilungen. -/
def erscheint (jetzt : Nat) (vs : List Verurteilung) (art : Art) (e : Eintrag) : Bool :=
  !getilgt jetzt vs e.verurteilung &&
    (match art with
     | .normal => !beschraenktImRegister jetzt vs e.verurteilung
     | _ => e.gekennzeichnet)

/-- § 10 Abs 1 und 3 StRegG: Ergebnis des Antrags des Verurteilten (nur Eintragsliste des
    Antragstellers). -/
def bescheinigung (jetzt : Nat) (art : Art) (ausgewiesen gefahndet : Bool) (es : List Eintrag) :
    Ergebnis :=
  if !ausgewiesen || gefahndet then .abgelehnt
  else
    let n := (es.filter (erscheint jetzt (es.map (·.verurteilung)) art)).length
    if n = 0 then .keineVerurteilung else .eintraege n

/-! ## Beispiele und Sätze -/

/-- Beispiel Anton (siehe Fall 6.11): vier Monate bedingt (Monat 0), Geldstrafe 100 Tagessätze mit
    50 Tagen Ersatzfreiheitsstrafe (Monat 40, vollzogen im Monat 41). -/
def a1 : Verurteilung := { rechtskraft := 0, freiheitTage := 120, bedingtAb := some 0 }
/-- Zweite Verurteilung Antons. -/
def a2 : Verurteilung := { rechtskraft := 40, tagessaetze := 100, ersatzTage := 50,
                           vollzug := .beendetIm 41 }

/-- Beschränkungsbeginn: 120 Tage (mehr als drei, höchstens sechs Monate) erst drei Jahre nach der
    bedingten Nachsicht; 50 Tage sofort mit der Rechtskraft; ein Jahr und ein Tag nie. -/
example :
    beschraenkungsbeginn a1 = .ab 36 ∧ beschraenkungsbeginn a2 = .ab 40 ∧
    beschraenkungsbeginn { rechtskraft := 0, freiheitTage := 361 } = .niemals ∧
    beschraenkungsbeginn { rechtskraft := 0, freiheitTage := 120, vollzug := .offen } = .unbestimmt ∧
    beschraenkungsbeginn { rechtskraft := 7, freiheitTage := 300, nurTatenVor21 := true,
                           bedingtAb := some 7 } = .ab 43 := by
  decide

/-- Anton im Monat 35, 107 und 125: im Monat 35 ist die erste Verurteilung noch nicht beschränkt (Abs 3,
    drei Jahre ab dem Monat 0); im Monat 107 sind beide beschränkt; im Monat 125 sind beide
    getilgt. Eine Behörde nach Z 3 sieht beide bis dahin, jede sonstige Stelle ab Monat 107 keine. -/
theorem anton_beschraenkung :
    beschraenktImRegister 35 [a1] a1 = false ∧
    beschraenktImRegister 107 [a1, a2] a1 = true ∧ beschraenktImRegister 107 [a1, a2] a2 = true ∧
    inAuskunft 107 [a1, a2] a1 .sonstige = false ∧ inAuskunft 107 [a1, a2] a1 .waffenZ3 = true ∧
    inAuskunft 35 [a1] a1 .sonstige = true ∧
    inAuskunft 125 [a1, a2] a1 .waffenZ3 = false := by
  decide

/-- Alles oder nichts bei mehreren (Abs 6 Satz 2): Ist die erste Verurteilung (hier bedingte Nachsicht
    erst im Monat 20, Beschränkung ab Monat 56) noch nicht beschränkt, bleibt auch die zweite
    (beschränkt ab Monat 40) im Monat 45 sichtbar, obwohl sie für sich beschränkt wäre. -/
theorem alles_oder_nichts :
    beschraenktBei 45 a2 = true ∧
    beschraenktImRegister 45 [{ a1 with bedingtAb := some 20 }, a2] a2 = false ∧
    beschraenktImRegister 60 [{ a1 with bedingtAb := some 20 }, a2] a2 = true := by
  decide

/-- Beispiele zur Bescheinigung: abgelehnt, keine Verurteilung (alles beschränkt), Einträge
    (nicht beschränkt), und die besondere Bescheinigung mit Kennzeichnung. -/
theorem bescheinigung_beispiele :
    bescheinigung 107 .normal true true [⟨a1, false⟩, ⟨a2, false⟩] = .abgelehnt ∧
    bescheinigung 107 .normal false false [⟨a1, false⟩] = .abgelehnt ∧
    bescheinigung 107 .normal true false [⟨a1, false⟩, ⟨a2, false⟩] = .keineVerurteilung ∧
    bescheinigung 35 .normal true false [⟨a1, false⟩] = .eintraege 1 ∧
    bescheinigung 45 .normal true false [⟨{ a1 with bedingtAb := some 20 }, false⟩, ⟨a2, false⟩]
      = .eintraege 2 ∧
    bescheinigung 107 .kinderJugend true false [⟨a1, true⟩, ⟨a2, false⟩] = .eintraege 1 ∧
    bescheinigung 125 .kinderJugend true false [⟨a1, true⟩, ⟨a2, true⟩] = .keineVerurteilung := by
  decide

/-- Beispiele zur Beschränkung bei mehreren Verurteilungen: fünf kleine Verurteilungen heben die
    Beschränkung auf (mehr als vier), eine dritte große auch. -/
example :
    let k : Verurteilung := { rechtskraft := 0, tagessaetze := 20, ersatzTage := 10 }
    beschraenktImRegister 1 [k, k, k, k] k = true ∧
    beschraenktImRegister 1 [k, k, k, k, k] k = false ∧
    beschraenktImRegister 1 [{ k with ersatzTage := 80 }, { k with ersatzTage := 80 },
      { k with ersatzTage := 80 }, { k with ersatzTage := 80 }] k = false := by
  decide

/-- Bei Empfängern: Gewerbe-Sicherheitsbehörde sieht Beschränktes, sonstige Stellen nicht; Z 8 nur bei
    Gefährdung. -/
example :
    Empfaenger.beschraenktErlaubt .gewerbeSicherheitZ4 false = true ∧
    Empfaenger.beschraenktErlaubt .sonstige true = false ∧
    Empfaenger.beschraenktErlaubt .jugendhilfeZ8 true = true ∧
    Empfaenger.beschraenktErlaubt .jugendhilfeZ8 false = false ∧
    Empfaenger.mussAngeben .gerichtsverfahrenZ1 = some true ∧
    Empfaenger.mussAngeben .passStaatsbuergerFremdeZ7 = some false ∧
    Empfaenger.mussAngeben .finanzstrafZ1a = none ∧
    Empfaenger.mussAngeben .staatsschutzZ6a = some true ∧
    Empfaenger.mussAngeben .abwehrZ6 = some false := by
  decide

/-- § 6 Abs 5, jede Ziffer des Abs 1: `some true` (Pflicht, Z 1, 2, 3, 5, 6a), `some false` (keine Pflicht,
    Z 4, 6, 7, 8, 9 und jede sonstige Stelle) und `none` (Z 1a, 1b, 2a: Verweis „Z 1 bis 3“ ungeklärt,
    Issue 75). Zeigt, dass jeder Ausgang erreicht wird. -/
theorem mussAngeben_jede_ziffer :
    Empfaenger.mussAngeben .gerichtsverfahrenZ1 = some true ∧
    Empfaenger.mussAngeben .finanzstrafZ1a = none ∧
    Empfaenger.mussAngeben .schutzberechtigteZ1b = none ∧
    Empfaenger.mussAngeben .gnadeZ2 = some true ∧
    Empfaenger.mussAngeben .vollzugZ2a = none ∧
    Empfaenger.mussAngeben .waffenZ3 = some true ∧
    Empfaenger.mussAngeben .gewerbeSicherheitZ4 = some false ∧
    Empfaenger.mussAngeben .sicherheitsueberpruefungZ5 = some true ∧
    Empfaenger.mussAngeben .abwehrZ6 = some false ∧
    Empfaenger.mussAngeben .staatsschutzZ6a = some true ∧
    Empfaenger.mussAngeben .passStaatsbuergerFremdeZ7 = some false ∧
    Empfaenger.mussAngeben .jugendhilfeZ8 = some false ∧
    Empfaenger.mussAngeben .vereineZ9 = some false ∧
    Empfaenger.mussAngeben .sonstige = some false := by
  decide

/-- § 1 Abs 5: Eine getilgte Verurteilung erscheint in keiner Auskunft. -/
theorem getilgt_nie_in_auskunft (jetzt : Nat) (vs : List Verurteilung) (v : Verurteilung)
    (e : Empfaenger) (g : Bool) (h : getilgt jetzt vs v = true) :
    inAuskunft jetzt vs v e g = false := by
  simp [inAuskunft, h]

/-- § 1 Abs 5: Eine getilgte Verurteilung erscheint in keiner Strafregisterbescheinigung, auch nicht
    in den besonderen. -/
theorem getilgt_nie_in_bescheinigung (jetzt : Nat) (vs : List Verurteilung) (art : Art) (e : Eintrag)
    (h : getilgt jetzt vs e.verurteilung = true) : erscheint jetzt vs art e = false := by
  simp [erscheint, h]

/-- § 6 Abs 1 Z 3: Die Behörde zur Prüfung der Verlässlichkeit erhält Auskunft über jede noch nicht
    getilgte Verurteilung, auch eine beschränkt auskunftspflichtige. -/
theorem waffenbehoerde_sieht_beschraenktes (jetzt : Nat) (vs : List Verurteilung)
    (v : Verurteilung) (g : Bool) (h : getilgt jetzt vs v = false) :
    inAuskunft jetzt vs v .waffenZ3 g = true := by
  simp [inAuskunft, h, Empfaenger.beschraenktErlaubt]

/-- § 6 Abs 1 und 4: Eine nicht aufgezählte Stelle erfährt von einer Verurteilung nur, wenn sie weder
    getilgt noch beschränkt ist. -/
theorem sonstige_sieht_nichts_beschraenktes (jetzt : Nat) (vs : List Verurteilung)
    (v : Verurteilung) (g : Bool) (h : inAuskunft jetzt vs v .sonstige g = true) :
    getilgt jetzt vs v = false ∧ beschraenktImRegister jetzt vs v = false := by
  simp only [inAuskunft, Empfaenger.beschraenktErlaubt, Bool.or_false, Bool.and_eq_true,
    Bool.not_eq_true'] at h
  exact h

/-- § 6 Abs 2 Z 1: Bis zu drei Monaten Freiheits- und Ersatzfreiheitsstrafe ist die Auskunft ab der
    Rechtskraft beschränkt (soweit keine weiteren Verurteilungen in Betracht kommen). -/
theorem kleine_strafe_sofort_beschraenkt (v : Verurteilung) (jetzt : Nat)
    (h : freiheitUndErsatz v ≤ 90) (hj : v.rechtskraft ≤ jetzt) : beschraenktBei jetzt v = true := by
  have h2 : abs2 v = true := by simp [abs2, h]
  simp [beschraenktBei, beschraenkungsbeginn, h2, hj]

/-- § 6 Abs 3 und 2: Die Beschränkung der einzelnen Verurteilung bleibt bestehen. -/
theorem beschraenktBei_monoton (v : Verurteilung) (jetzt jetzt' : Nat) (h : jetzt ≤ jetzt')
    (hb : beschraenktBei jetzt v = true) : beschraenktBei jetzt' v = true := by
  unfold beschraenktBei at *
  rcases he : beschraenkungsbeginn v with _ | m | _ <;> simp [he] at hb ⊢
  omega

/-- § 10 Abs 1a, 1c, 1e StRegG: Die besonderen Bescheinigungen ignorieren § 6; sie zeigen jede nicht
    getilgte gekennzeichnete Verurteilung. -/
theorem besondere_bescheinigung_ignoriert_beschraenkung (jetzt : Nat) (vs : List Verurteilung)
    (art : Art) (e : Eintrag) (h : art ≠ .normal) :
    erscheint jetzt vs art e = (!getilgt jetzt vs e.verurteilung && e.gekennzeichnet) := by
  cases art <;> simp_all [erscheint]

/-- § 10 Abs 3 StRegG: Wer sich nicht ausweist oder gefahndet wird, erhält nie eine Bescheinigung,
    auch keine leere. -/
theorem ohne_ausweis_abgelehnt (jetzt : Nat) (art : Art) (g : Bool) (es : List Eintrag) :
    bescheinigung jetzt art false g es = .abgelehnt := by
  simp [bescheinigung]

end AustrianLawLean.TilgG.Auskunft
