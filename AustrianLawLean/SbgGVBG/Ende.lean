import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.GemVBG.Endtermin
import AustrianLawLean.SbgGVBG.Dienstverhaeltnis

/-!
# Gemeinde-Vertragsbedienstetengesetz 2001 Salzburg (Gem-VBG): Urlaubsentschädigung, Kündigungstermin, Abfertigung

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Salzburger Gemeinde-Vertragsbedienstetengesetz 2001 (Gesetzesnummer 20000153), Gesamtfassung vom
25. Dezember 2026.

**§ 47 Gem-VBG (LSB40031450, in Kraft seit 16. Juli 2026).** Abs 1: Anspruch auf Entschädigung, wenn das Dienstverhältnis „nach
dem Entstehen des Urlaubsanspruchs, jedoch vor Verbrauch des Erholungsurlaubs endet“; „Für bereits verfallenen Erholungsurlaub
gebührt keine Urlaubsentschädigung.“ Bei Entlassung aus Verschulden oder unberechtigtem Austritt geht der Urlaubsanspruch
verloren, „der Anspruch auf Urlaubsentschädigung bleibt in diesem Fall gewahrt.“ Abs 2a: Beim unberechtigten vorzeitigen
Austritt ist statt des Jahresurlaubs „das Vierfache der Wochendienstzeit“ zugrunde zu legen. Abs 3: Bei Übernahme in ein
öffentlich-rechtliches Dienstverhältnis zur Gemeinde „besteht kein Anspruch auf Urlaubsentschädigung.“ Abs 2: „Fünf Arbeitstage
oder sechs Werktage entsprechen dabei jeweils sieben Kalendertagen.“

**§ 117 Gem-VBG (LSB40026972):** „Die Kündigungsfrist hat, wenn sie nach Wochen bemessen ist, mit dem Ablauf einer
Kalenderwoche, wenn sie nach Monaten bemessen ist, mit dem Ablauf eines Kalendermonats zu enden.“

**§ 120 Gem-VBG (LSB40031491, in Kraft seit 16. Juli 2026).** Abs 1: Abfertigung für Dienstverhältnisse, die „vor dem 1. Jänner
2003 begonnen“ haben. Abs 2: kein Anspruch bei Zeitablauf befristeter Verhältnisse (Z 1), Kündigung durch die Gemeinde nach
§ 116 Abs 2 Z 1, 3 oder 6 (Z 2), Eigenkündigung (Z 3), verschuldeter Entlassung (Z 4), Entlassung nach § 119 Abs 3 oder 4
(Z 5), unbegründetem Austritt (Z 6), einvernehmlicher Auflösung ohne Vereinbarung (Z 7) und Ende nach § 114 Abs 1 Z 4 (Z 8).
Abs 3: trotz Eigenkündigung „innerhalb von sechs Monaten“ nach Eheschließung, Geburt, Annahme oder Pflegeübernahme, „spätestens
drei Monate vor Ablauf einer Karenz“ oder während einer Teilzeit nach MSchG oder VKG. Abs 5: ebenso nach mindestens zehn
ununterbrochenen Jahren ab 65 (Männer) bzw. 60 (Frauen) oder wegen vorzeitiger Alterspension bei langer Versicherungsdauer,
und wegen einer Pension wegen geminderter Arbeitsfähigkeit ohne Mindestdauer. Abs 9: „3 Jahren das Zweifache, 5 Jahren das
Dreifache, 10 Jahren das Vierfache, 15 Jahren das Sechsfache, 20 Jahren das Neunfache, 25 Jahren das Zwölffache“. Abs 12: Beim
Tod der Sterbekostenbeitrag, „die Hälfte der Abfertigung“, unter drei Jahren „das Einfache“.

## Geltungsbeginn

§§ 47 und 120 in der laut RIS seit dem 16. Juli 2026 geltenden Fassung; die Funktionen nehmen das Ende des
Dienstverhältnisses als `stichtag` und geben für frühere Tage `none`. § 117 steht in der seit dem 1. Jänner 2023 geltenden Fassung (LSB40026972), `endtermin` nimmt den Tag des Zugangs. § 120
Abs 1a (Ausbildungsverhältnis vor 2003) ist die Eingabe `ausbildungAnschluss`.

## Lesarten

* **Sechs Monate (§ 120 Abs 3):** Die Kündigung ist eine Erklärung innerhalb einer Frist; ihr Ende an einem freien Tag rückt
  auf den nächsten Werktag (`Grundlagen.Fristende`, `Regel.zivilrecht`; am Karfreitag offen).
* **Amtsverlust (§ 119 Abs 3 und 4, LSB40026973):** „jeder Anspruch der oder des Vertragsbediensteten aus dem Dienstvertrag“ ist nach dem
  Wortlaut erloschen; ob das Unionsrecht den Mindesturlaub dennoch abgelten lässt, gibt `entschaedigung` als `offen` aus.
* **Kalendertage (§ 47 Abs 2):** Die Umrechnung gibt Bruchteile (Zähler und Nenner); eine Rundung ordnet der Text nicht an.
* **Abs 2a:** Das Vierfache der Wochendienstzeit tritt an die Stelle des für das Kalenderjahr gebührenden gesamten
  Erholungsurlaubs; Verbrauch und Aliquotierung bleiben Sache des Aufrufers.
* **Geschlecht (§ 120 Abs 5 lit a):** Das Alter 65 bzw. 60 nach dem Wortlaut; eine Verfassungs- oder Unionsrechtsfrage zur
  ungleichen Altersgrenze wird nicht geprüft.
* **Abfertigung unter drei Jahren (Lesart):** Abs 1 gibt die Abfertigung nur „nach Maßgabe der folgenden Bestimmungen“, und die
  Staffel des Abs 9 beginnt bei „3 Jahren“. Das Modell sagt darum unter 36 Monaten `nein`, auch bei den Fällen der Abs 3 und 5,
  die keine eigene Mindestdauer unter drei Jahren kennen (Abs 5 Z 1 verlangt zehn Jahre, Abs 5 Z 2 keine, die Höhe richtet
  sich aber nach Abs 9). Der Sterbekostenbeitrag (Abs 12) ist davon nicht berührt.
* **Konkreter Unterhaltsanspruch (Abs 12, Analogie):** Der Sterbekostenbeitrag gebührt nur den gesetzlichen Erben, „zu deren
  Unterhalt der Erblasser gesetzlich verpflichtet war“. Die Eingabe ist der konkrete Anspruch im Zeitpunkt des Todes (siehe
  Spannungen).

## Spannungen

### Sterbekostenbeitrag: konkreter Unterhaltsanspruch
**Art:** Analogie

**Wortlaut:** § 120 Abs 12 Gem-VBG „Der Sterbekostenbeitrag gebührt nur den gesetzlichen Erben, zu deren Unterhalt der Erblasser
gesetzlich verpflichtet war.“ (LSB40031491)

**Rechtsprechung:** OGH 29. 4. 2021, 9ObA23/21d (außerordentliche Revision zurückgewiesen,
`ECLI:AT:OGH0002:2021:009OBA00023.21D.0429.000`), zum gleichartigen § 38 Abs 6 des steirischen Gesetzes („zu deren
Erhaltung“): Der gesetzliche Erbe hat den Anspruch nur, »wenn er tatsächlich einen konkreten Unterhaltsanspruch im Zeitpunkt
des Todes des Erblassers hatte«. Der Wortlaut in Salzburg sagt das nicht ausdrücklich; eine Entscheidung zu § 120 Abs 12 wurde
nicht gefunden.

**Modell:** `sterbekostenbeitragHalbe` verlangt den konkreten Anspruch; die Übertragung auf Salzburg ist eine **Analogie**.

## Rechtsprechung

* **OGH 29. 10. 2014, 9ObA88/14b** (`ECLI:AT:OGH0002:2014:009OBA00088.14B.1029.000`), zu einem Salzburger
  Gemeindedienstverhältnis: Eine Kündigung, die der Bürgermeister ohne den nötigen Beschluss der Gemeindevorstehung ausspricht,
  wird durch die nachträgliche Genehmigung nur wirksam, wenn die Kündigungsfrist des § 117 zum beabsichtigten Termin gewahrt
  bleibt; sonst ist neuerlich zu kündigen. `endtermin` setzt eine wirksame Kündigung voraus.
* Zum Sterbekostenbeitrag siehe Spannungen.
* Abfrage (RIS, 25. 12. 2026): Entscheidungstexte der Justiz zu ‚Gemeinde-Vertragsbedienstetengesetz‘ und
  ‚Gemeindevertragsbedienstetengesetz‘ mit ‚Abfertigung‘ (je 10 Treffer), ‚Urlaubsentschädigung‘ (2 und 3) und
  ‚Urlaubsersatzleistung‘ (3 und 1); gelesen wurden nur einzelne, darunter keine weitere zu §§ 47 und 120. Rechtssätze der
  Justiz, des VwGH und des VfGH: keine Treffer. Zum unberechtigten Austritt vgl. RS0133974 (`StmkGVBG.Ende`, Spannungen).

## Befunde

* **Unbegründeter Austritt kostet nicht die Entschädigung (`sbg_austritt_entschaedigung`):** Anders als in der Steiermark
  (§ 27 Abs 3 GVBG) bleibt der Anspruch, wird aber auf vier Wochendienstzeiten bemessen.
* **Drei Jahre (`sbg_abfertigung_drei_jahre`):** Unter 36 Monaten gibt das Modell keine Abfertigung (Lesart).
* **Abfertigung für Altverträge (`sbg_abfertigung_beginn_ab_2003`):** Bei Beginn ab 2003 gilt die Mitarbeitervorsorge,
  außer beim unmittelbaren Anschluss an ein vor 2003 begonnenes Ausbildungsverhältnis (§ 120 Abs 1a).

## Nicht modelliert

* § 47 Abs 2 Z 1 bis 3 über die Summe hinaus (welche Nebengebühren pauschaliert sind), Abs 4, Abs 5 (Erben).
* § 120 Abs 4 (ein Anspruch je Kind, Vorrang; kein Anspruch nach Abs 3 bei einem weiteren Dienstverhältnis zu einer
  inländischen Gebietskörperschaft: Teil der Eingabe `sonder`), Abs 6 bis 8 (Gleitpension), Abs 10 und 11 (Beschäftigungsausmaß, Zurechnung).
* Ob eine Kündigung wirksam ist (§ 116 mit § 114 Abs 3 Gem-VBG: Form und Grund) und der besondere Kündigungsschutz
  (Mutter- und Elternschutz, § 122; Arbeitsplatz-Sicherungsgesetz, § 123; Behinderteneinstellungsgesetz; Personalvertretung).
* § 118 und § 119 Abs 2a bis 6 stehen in `SbgGVBG.Aufloesung` (Entlassungsgründe des Abs 2: Eingabe); § 120a (BMSVG).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 47, 117, 120 Gem-VBG (Salzburg) | `sbg_abfertigung_beginn_ab_2003`, `sbg_abfertigung_monoton`, `sbg_austritt_entschaedigung`

namespace AustrianLawLean.SbgGVBG.Ende

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.GemVBG
open AustrianLawLean.Grundlagen.Fristende (Regel argKalender)

/-- Fassung der §§ 47 und 120 seit dem 16. Juli 2026. -/
def geltungsbeginn : Datum := ⟨2026, 7, 16⟩

/-- Art der Beendigung, soweit §§ 47 und 120 an sie anknüpfen. -/
inductive Beendigung where
  /-- Befristetes Dienstverhältnis endet durch Zeitablauf. -/
  | zeitablauf
  /-- Kündigung durch die Gemeinde; `z136`: Grund nach § 116 Abs 2 Z 1, 3 oder 6. -/
  | kuendigungGemeinde (z136 : Bool)
  /-- Kündigung durch die oder den Vertragsbediensteten. -/
  | kuendigungDienstnehmer
  /-- Entlassung nach § 119 Abs 2; `verschuldet`. -/
  | entlassung (verschuldet : Bool)
  /-- Entlassung nach § 119 Abs 3 oder 4. -/
  | verlust
  /-- Vorzeitiger Austritt; `wichtigerGrund` nach § 119 Abs 5. -/
  | austritt (wichtigerGrund : Bool)
  /-- Einvernehmliche Auflösung. -/
  | einvernehmlich (abfertigungVereinbart : Bool)
  /-- Ende nach § 114 Abs 1 Z 4 (Richteramt beim Landesverwaltungsgericht). -/
  | richteramt
  /-- Ende nach § 113 Abs 9 (lange Dienstverhinderung, § 114 Abs 1 Z 3); § 120 Abs 2 schließt es nicht aus. -/
  | verhinderung
  /-- Tod. -/
  | tod
  deriving DecidableEq, Repr

/-- § 120 Abs 1 und 1a: Die Abfertigung des § 120 gibt es für Dienstverhältnisse, die vor dem 1. Jänner 2003 begonnen haben,
und (`ausbildungAnschluss`) wenn ein vor 2003 begonnenes, ab 2003 beendetes Ausbildungsverhältnis zur Gemeinde unmittelbar
in das Dienstverhältnis übergegangen ist. -/
def abfertigungsRegime (dienstbeginn : Datum) (ausbildungAnschluss : Bool) : Bool :=
  Datum.lt dienstbeginn ⟨2003, 1, 1⟩ || ausbildungAnschluss

/-- § 120 Abs 1 und 2 und 3: Anspruch dem Grunde nach. `sonder`: ein Tatbestand der Abs 3, 5 oder 6 ist erfüllt und nicht nach
Abs 4 ausgeschlossen (etwa durch ein weiteres Dienstverhältnis zu einer inländischen Gebietskörperschaft); nur bei
Eigenkündigung maßgeblich. `ausbildungAnschluss`: Fall des Abs 1a. `dienstMonate` ist die (nach Abs 11 zugerechnete) Dauer in
vollen Monaten: Unter drei Jahren besteht kein Anspruch (Lesart zu Abs 1 und 9, siehe Lesarten). `none` vor dem
Geltungsbeginn, beim Tod (Abs 12) und bei Dienstbeginn ab 2003 ohne Fall des Abs 1a (§ 120a). -/
def abfertigungDemGrunde (stichtag dienstbeginn : Datum) (dienstMonate : Nat) (b : Beendigung) (sonder : Wertung)
    (ausbildungAnschluss : Bool) : Option Wertung :=
  if Datum.lt stichtag geltungsbeginn then none
  else if abfertigungsRegime dienstbeginn ausbildungAnschluss = false then none
  else if b = .tod then none
  else if dienstMonate < 36 then some .nein
  else match b with
    | .tod => none
    | .zeitablauf => some .nein
    | .kuendigungGemeinde z => some (if z then .nein else .ja)
    | .kuendigungDienstnehmer => some sonder
    | .entlassung v => some (if v then .nein else .ja)
    | .verlust => some .nein
    | .austritt g => some (if g then .ja else .nein)
    | .einvernehmlich v => some (if v then .ja else .nein)
    | .richteramt => some .nein
    | .verhinderung => some .ja

/-- § 120 Abs 3 Z 1 bis 4: Kündigung innerhalb von sechs Monaten nach dem Ereignis; der letzte Tag zählt mit und rückt von
einem freien Tag auf den nächsten Werktag. Ein Ereignis
vor 2000 rechnet das Modell nicht (`offen`). -/
def innerhalbSechsMonate (ereignis kuendigung : Datum) : Wertung :=
  if Datum.lt ereignis ⟨2000, 1, 1⟩ then .offen
  else if Datum.lt kuendigung ereignis then .nein
  else (Regel.zivilrecht.ende (argKalender .offen) (Datum.plusMonate ereignis 6).toTag).rechtzeitig kuendigung.toTag

/-- § 120 Abs 5 Z 1 lit a: Eigenkündigung nach mindestens zehn ununterbrochenen Jahren ab 65 (Männer) bzw. 60 (Frauen), in
vollen Monaten. -/
def alterAbfertigung (frau : Bool) (alterMonate dienstMonate : Nat) : Bool :=
  decide (120 ≤ dienstMonate ∧ (if frau then 720 else 780) ≤ alterMonate)

/-- § 120 Abs 9: Vielfaches des letzten Monatsentgelts samt Kinderzulage nach der zugerechneten Dauer in vollen Monaten;
unter drei Jahren `none`. -/
def vielfaches (dienstMonate : Nat) : Option Nat :=
  if dienstMonate < 36 then none
  else if dienstMonate < 60 then some 2
  else if dienstMonate < 120 then some 3
  else if dienstMonate < 180 then some 4
  else if dienstMonate < 240 then some 6
  else if dienstMonate < 300 then some 9
  else some 12

/-- § 120 Abs 12: Sterbekostenbeitrag in halben Monatsentgelten: die Hälfte der Abfertigung, unter drei Jahren das Einfache.
`konkreterUnterhaltsanspruch`: Ein gesetzlicher Erbe hatte im Zeitpunkt des Todes tatsächlich einen konkreten
Unterhaltsanspruch gegen den Erblasser (Analogie zu OGH 9ObA23/21d, siehe Spannungen); nur ihm gebührt der Beitrag, sonst
kann er anderen gewährt werden (Ermessen: `none`). `none` auch vor dem Geltungsbeginn und bei Dienstbeginn ab 2003 ohne
Fall des Abs 1a. -/
def sterbekostenbeitragHalbe (stichtag dienstbeginn : Datum) (dienstMonate : Nat) (konkreterUnterhaltsanspruch ausbildungAnschluss : Bool) :
    Option Nat :=
  if Datum.lt stichtag geltungsbeginn then none
  else if abfertigungsRegime dienstbeginn ausbildungAnschluss = false then none
  else if konkreterUnterhaltsanspruch = false then none
  else some (match vielfaches dienstMonate with
    | some v => v
    | none => 2)

/-- § 117: letzter Tag des Dienstverhältnisses bei einer Kündigung, die am Tag `zugang` zugeht (Frist aus
`SbgGVBG.Dienstverhaeltnis.kuendigungsfrist`). Setzt eine wirksame Kündigung voraus; besonderer Kündigungsschutz wird
nicht geprüft. `none` für einen Zugang vor dem 1. Jänner 2023 (Fassung des § 117). -/
def endtermin (zugang : Datum) (dienstMonate : Nat) : Option Datum :=
  if Datum.lt zugang ⟨2023, 1, 1⟩ then none
  else some (GemVBG.endterminDerFrist zugang (SbgGVBG.Dienstverhaeltnis.kuendigungsfrist dienstMonate))

/-- § 47 Abs 1 und 3: Gibt es eine Urlaubsentschädigung? `unverbraucht`: ein entstandener Urlaubsanspruch ist beim Ende noch
nicht verbraucht; `verfallen`: er ist bereits verfallen. Beim Amtsverlust (§ 119 Abs 3 und 4) `offen` (siehe Lesarten).
`none` vor dem Geltungsbeginn. -/
def entschaedigung (stichtag : Datum) (b : Beendigung) (uebernahmeGemeinde unverbraucht verfallen : Bool) :
    Option Wertung :=
  if Datum.lt stichtag geltungsbeginn then none
  else if uebernahmeGemeinde || !unverbraucht || verfallen then some .nein
  else if b = .verlust then some .offen
  else some .ja

/-- § 47 Abs 1 Satz 3 und § 119 Abs 3 und 4: Verliert die Person den Anspruch auf den Urlaub selbst? `none` vor dem
Geltungsbeginn. -/
def urlaubVerloren (stichtag : Datum) (b : Beendigung) : Option Bool :=
  if Datum.lt stichtag geltungsbeginn then none
  else some (match b with
    | .entlassung true => true
    | .austritt false => true
    | .verlust => true
    | _ => false)

/-- § 47 Abs 2a: Jahresurlaub in Stunden, der in die Bemessung eingeht: beim unberechtigten Austritt das Vierfache der
Wochendienstzeit, sonst der „im Zeitpunkt des Ausscheidens aus dem Dienstverhältnis bestehende Anspruch“ (§ 47 Abs 2).
`offenerUrlaubStunden` ist der gebührende, beim Ausscheiden noch nicht verbrauchte Urlaub des Jahres, im Austrittsjahr also
nach § 38 Abs 3 anteilig, nicht der volle Jahresurlaub. Ob überhaupt ein Anspruch besteht, sagt `entschaedigung`. `none` vor
dem Geltungsbeginn. -/
def grundlageStunden (stichtag : Datum) (b : Beendigung) (offenerUrlaubStunden wochendienstStunden : Nat) : Option Nat :=
  if Datum.lt stichtag geltungsbeginn then none
  else some (if b = .austritt false then 4 * wochendienstStunden else offenerUrlaubStunden)

/-- § 47 Abs 2 Satz 4 und 5: Kalendertage zu einem Urlaubsanspruch in Arbeitstagen (Zähler, Nenner 5). -/
def kalendertageAusArbeitstagen (arbeitstage : Nat) : Nat × Nat := (arbeitstage * 7, 5)

/-- § 47 Abs 2 Z 1 bis 3: Bemessungsgrundlage in Sechstelcent: Monatsbezug samt aliquoten Sonderzahlungen (ein Sechstel) und
pauschalierten Nebengebühren. -/
def bemessungSechstelCent (monatsbezugCent nebengebuehrenCent : Nat) : Nat :=
  6 * monatsbezugCent + monatsbezugCent + 6 * nebengebuehrenCent

/-! ## Sätze -/

/-- § 120 Abs 1 und 1a: Bei Dienstbeginn ab 1. Jänner 2003 gibt das Modell für § 120 keine Aussage, am 31. Dezember 2002
schon; mit einem Ausbildungsverhältnis nach Abs 1a auch bei späterem Beginn. -/
theorem sbg_abfertigung_beginn_ab_2003 :
    abfertigungDemGrunde ⟨2027, 1, 1⟩ ⟨2002, 12, 31⟩ 120 (.kuendigungGemeinde false) .nein false = some .ja ∧
    abfertigungDemGrunde ⟨2027, 1, 1⟩ ⟨2003, 1, 1⟩ 120 (.kuendigungGemeinde false) .nein false = none ∧
    sterbekostenbeitragHalbe ⟨2027, 1, 1⟩ ⟨2003, 1, 1⟩ 60 true false = none ∧
    abfertigungDemGrunde ⟨2027, 1, 1⟩ ⟨2005, 1, 1⟩ 120 (.kuendigungGemeinde false) .nein true = some .ja ∧
    sterbekostenbeitragHalbe ⟨2027, 1, 1⟩ ⟨2005, 1, 1⟩ 60 true true = some 3 := by
  decide

/-- Beispiel: § 120 Abs 2 für ein Dienstverhältnis seit 1995. -/
example :
    abfertigungDemGrunde ⟨2027, 1, 1⟩ ⟨1995, 1, 1⟩ 120 .zeitablauf .ja false = some .nein ∧
    abfertigungDemGrunde ⟨2027, 1, 1⟩ ⟨1995, 1, 1⟩ 120 (.kuendigungGemeinde true) .nein false = some .nein ∧
    abfertigungDemGrunde ⟨2027, 1, 1⟩ ⟨1995, 1, 1⟩ 120 .kuendigungDienstnehmer .ja false = some .ja ∧
    abfertigungDemGrunde ⟨2027, 1, 1⟩ ⟨1995, 1, 1⟩ 120 .kuendigungDienstnehmer .offen false = some .offen ∧
    abfertigungDemGrunde ⟨2027, 1, 1⟩ ⟨1995, 1, 1⟩ 120 (.entlassung true) .nein false = some .nein ∧
    abfertigungDemGrunde ⟨2027, 1, 1⟩ ⟨1995, 1, 1⟩ 120 (.entlassung false) .nein false = some .ja ∧
    abfertigungDemGrunde ⟨2027, 1, 1⟩ ⟨1995, 1, 1⟩ 120 .verlust .nein false = some .nein ∧
    abfertigungDemGrunde ⟨2027, 1, 1⟩ ⟨1995, 1, 1⟩ 120 (.austritt true) .nein false = some .ja ∧
    abfertigungDemGrunde ⟨2027, 1, 1⟩ ⟨1995, 1, 1⟩ 120 (.einvernehmlich false) .nein false = some .nein ∧
    abfertigungDemGrunde ⟨2027, 1, 1⟩ ⟨1995, 1, 1⟩ 120 .richteramt .nein false = some .nein ∧
    abfertigungDemGrunde ⟨2027, 1, 1⟩ ⟨1995, 1, 1⟩ 120 .verhinderung .nein false = some .ja ∧
    abfertigungDemGrunde ⟨2027, 1, 1⟩ ⟨1995, 1, 1⟩ 120 .tod .nein false = none ∧
    abfertigungDemGrunde ⟨2026, 7, 15⟩ ⟨1995, 1, 1⟩ 120 .zeitablauf .nein false = none := by
  decide

/-- Grenze beidseitig (§ 120 Abs 1 und 9): Nach 35 Monaten kein Anspruch, auch wenn die Art der Beendigung ihn zuließe; nach
36 Monaten besteht er. -/
theorem sbg_abfertigung_drei_jahre :
    abfertigungDemGrunde ⟨2027, 1, 1⟩ ⟨1995, 1, 1⟩ 35 (.kuendigungGemeinde false) .nein false = some .nein ∧
    abfertigungDemGrunde ⟨2027, 1, 1⟩ ⟨1995, 1, 1⟩ 36 (.kuendigungGemeinde false) .nein false = some .ja ∧
    abfertigungDemGrunde ⟨2027, 1, 1⟩ ⟨1995, 1, 1⟩ 35 .kuendigungDienstnehmer .ja false = some .nein ∧
    abfertigungDemGrunde ⟨2027, 1, 1⟩ ⟨1995, 1, 1⟩ 36 .kuendigungDienstnehmer .ja false = some .ja ∧
    abfertigungDemGrunde ⟨2027, 1, 1⟩ ⟨1995, 1, 1⟩ 35 .verhinderung .nein false = some .nein ∧
    abfertigungDemGrunde ⟨2027, 1, 1⟩ ⟨1995, 1, 1⟩ 35 .tod .nein false = none := by
  decide

/-- Grenze beidseitig (Geltungsbeginn 16. Juli 2026): am 15. Juli keine Aussage, am 16. Juli schon. Unbegründeter Austritt
schließt die Abfertigung aus, die einvernehmliche Auflösung mit Vereinbarung nicht. -/
theorem sbg_ende_stichtag_grenze :
    abfertigungDemGrunde ⟨2026, 7, 16⟩ ⟨1995, 1, 1⟩ 120 (.austritt false) .nein false = some .nein ∧
    abfertigungDemGrunde ⟨2026, 7, 16⟩ ⟨1995, 1, 1⟩ 120 (.einvernehmlich true) .nein false = some .ja ∧
    abfertigungDemGrunde ⟨2026, 7, 15⟩ ⟨1995, 1, 1⟩ 120 (.einvernehmlich true) .nein false = none ∧
    sterbekostenbeitragHalbe ⟨2026, 7, 16⟩ ⟨1995, 1, 1⟩ 60 true false = some 3 ∧
    sterbekostenbeitragHalbe ⟨2026, 7, 15⟩ ⟨1995, 1, 1⟩ 60 true false = none ∧
    grundlageStunden ⟨2026, 7, 16⟩ (.austritt false) 240 40 = some 160 ∧
    grundlageStunden ⟨2026, 7, 15⟩ (.austritt false) 240 40 = none := by
  decide

/-- Die Vielfachen der Abfertigung werden mit der Dauer nie kleiner (ohne Höhe zählt als null). -/
theorem sbg_abfertigung_monoton (a b : Nat) (h : a ≤ b) : (vielfaches a).getD 0 ≤ (vielfaches b).getD 0 := by
  unfold vielfaches
  repeat' (first | split)
  all_goals (simp only [Option.getD] <;> omega)

/-- Beispiel: Anwendung der Monotonie. -/
example : (vielfaches 40).getD 0 ≤ (vielfaches 200).getD 0 := sbg_abfertigung_monoton 40 200 (by decide)

/-- Grenze beidseitig (§ 120 Abs 9): unter 3 Jahren keine Höhe, dann die Vielfachen. -/
theorem sbg_vielfaches_grenzen :
    vielfaches 35 = none ∧ vielfaches 36 = some 2 ∧ vielfaches 60 = some 3 ∧ vielfaches 120 = some 4 ∧
    vielfaches 180 = some 6 ∧ vielfaches 240 = some 9 ∧ vielfaches 299 = some 9 ∧ vielfaches 300 = some 12 := by
  decide

/-- Grenze beidseitig (§ 120 Abs 3): Geburt am 31. August 2027, Kündigung bis 29. Februar 2028 innerhalb der sechs Monate, am
1. März nicht mehr. Geburt am 11. Jänner 2027: die sechs Monate enden an einem Sonntag, Montag, 12. Juli, ist rechtzeitig. -/
theorem sbg_sechs_monate_grenze :
    innerhalbSechsMonate ⟨2027, 8, 31⟩ ⟨2028, 2, 29⟩ = .ja ∧ innerhalbSechsMonate ⟨2027, 8, 31⟩ ⟨2028, 3, 1⟩ = .nein ∧
    innerhalbSechsMonate ⟨2027, 8, 31⟩ ⟨2027, 8, 30⟩ = .nein ∧ innerhalbSechsMonate ⟨2027, 1, 11⟩ ⟨2027, 7, 12⟩ = .ja ∧
    innerhalbSechsMonate ⟨2027, 1, 11⟩ ⟨2027, 7, 13⟩ = .nein := by
  decide +kernel

/-- § 120 Abs 12: Ohne unterhaltsberechtigten gesetzlichen Erben legt das Modell keine Höhe fest. -/
theorem sbg_sterbekosten :
    sterbekostenbeitragHalbe ⟨2027, 1, 1⟩ ⟨1995, 1, 1⟩ 35 true false = some 2 ∧
    sterbekostenbeitragHalbe ⟨2027, 1, 1⟩ ⟨1995, 1, 1⟩ 60 true false = some 3 ∧
    sterbekostenbeitragHalbe ⟨2027, 1, 1⟩ ⟨1995, 1, 1⟩ 60 false false = none := by
  decide

/-- Grenze beidseitig (§ 120 Abs 5): Männer ab 65 (780 Monate), Frauen ab 60 (720), jeweils mit zehn Dienstjahren. -/
theorem sbg_alter_grenze :
    alterAbfertigung false 779 120 = false ∧ alterAbfertigung false 780 120 = true ∧
    alterAbfertigung true 719 120 = false ∧ alterAbfertigung true 720 120 = true ∧
    alterAbfertigung true 720 119 = false := by
  decide

/-- § 47: Beim unberechtigten Austritt gehen Urlaub verloren, die Entschädigung aber nicht, und ihre Grundlage sind vier
Wochendienstzeiten. -/
theorem sbg_austritt_entschaedigung :
    urlaubVerloren ⟨2027, 1, 1⟩ (.austritt false) = some true ∧
    entschaedigung ⟨2027, 1, 1⟩ (.austritt false) false true false = some .ja ∧
    grundlageStunden ⟨2027, 1, 1⟩ (.austritt false) 240 40 = some 160 ∧
    grundlageStunden ⟨2027, 1, 1⟩ (.austritt true) 240 40 = some 240 ∧
    urlaubVerloren ⟨2027, 1, 1⟩ (.austritt true) = some false := by
  decide

/-- Beispiel (§ 47 Abs 3): keine Entschädigung bei Übernahme in ein öffentlich-rechtliches Dienstverhältnis oder für verfallenen
Urlaub, nicht ohne unverbrauchten Urlaub; beim Amtsverlust offen. -/
example : entschaedigung ⟨2027, 1, 1⟩ .zeitablauf true true false = some .nein ∧
    entschaedigung ⟨2027, 1, 1⟩ .zeitablauf false true true = some .nein ∧
    entschaedigung ⟨2027, 1, 1⟩ .zeitablauf false false false = some .nein ∧
    entschaedigung ⟨2027, 1, 1⟩ .verlust false true false = some .offen ∧
    urlaubVerloren ⟨2027, 1, 1⟩ .verlust = some true ∧ urlaubVerloren ⟨2026, 7, 15⟩ .verlust = none ∧
    entschaedigung ⟨2026, 7, 15⟩ .zeitablauf false true false = none := by decide

/-- Beispiel (§ 47 Abs 2): fünf Arbeitstage sind sieben Kalendertage; 2 400 Euro Monatsbezug ergeben mit Sonderzahlungen
2 800 Euro. -/
example : kalendertageAusArbeitstagen 5 = (35, 5) ∧ bemessungSechstelCent 240000 0 = 6 * 280000 := by decide

/-- Grenzen (§ 117): Kündigung am Montag, 4. Jänner 2027, nach drei Monaten (eine Woche): Ende Sonntag, 17. Jänner; nach einem
Jahr, Zugang 31. Jänner, Ende 28. Februar. -/
theorem sbg_endtermin :
    endtermin ⟨2027, 1, 4⟩ 3 = some ⟨2027, 1, 17⟩ ∧ endtermin ⟨2027, 1, 31⟩ 12 = some ⟨2027, 2, 28⟩ ∧
    endtermin ⟨2027, 2, 1⟩ 12 = some ⟨2027, 3, 31⟩ ∧ endtermin ⟨2022, 12, 31⟩ 12 = none := by
  decide +kernel

end AustrianLawLean.SbgGVBG.Ende
