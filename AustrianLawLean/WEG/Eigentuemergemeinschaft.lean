import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.ABGB.Miteigentum
import AustrianLawLean.WEG.Beschluss

/-!
# Eigentümergemeinschaft: Rechtsfähigkeit, Vertretung, Haftung (§ 18 WEG 2002)

Fassung: RIS, geltende Fassung am 22. Dezember 2026, CC BY 4.0, WEG 2002 (Gesetzesnummer `20001921`): § 18 (`NOR40080375`).

Zitate:
* **§ 18 WEG 2002:**
  * § 18 Abs 1 Satz 1: „Die Eigentümergemeinschaft kann in Angelegenheiten der Verwaltung der Liegenschaft Rechte erwerben und Verbindlichkeiten eingehen sowie klagen und geklagt werden.“
  * § 18 Abs 1 Satz 2: „Für Klagen gegen die Eigentümergemeinschaft ist das Gericht örtlich zuständig, in dessen Sprengel die Liegenschaft gelegen ist.“
  * § 18 Abs 1 Satz 3: „Bei diesem Gericht kann auch ein Wohnungseigentümer von der Eigentümergemeinschaft geklagt werden.“
  * § 18 Abs 1 Satz 4: „Forderungen gegen die Eigentümergemeinschaft können gegen die einzelnen Wohnungseigentümer nur nach Maßgabe des Abs. 4 zweiter Satz und nur durch gesonderte Klagsführung geltend gemacht werden.“
  * § 18 Abs 2 Satz 1: „Die Wohnungseigentümer können der Eigentümergemeinschaft aus ihrem Miteigentum erfließende Unterlassungsansprüche sowie die Liegenschaft betreffende Gewährleistungs- und Schadenersatzansprüche abtreten, wodurch die Eigentümergemeinschaft diese Ansprüche erwirbt und in eigenem Namen geltend machen kann.“
  * § 18 Abs 2 Satz 2: „Unterlässt die Eigentümergemeinschaft die Geltendmachung eines ihr abgetretenen Anspruchs und droht dadurch eine Frist für die Anspruchsverfolgung abzulaufen, so kann der betreffende Wohnungseigentümer den Anspruch für die Eigentümergemeinschaft geltend machen.“
  * § 18 Abs 3 Satz 1: „Die Eigentümergemeinschaft wird vertreten:“
  * § 18 Abs 3 Z 1 Satz 1: „wenn ein Verwalter bestellt ist,“
  * § 18 Abs 3 Z 1 lit a: „durch den Verwalter,“
  * § 18 Abs 3 Z 1 lit b: „in Fragen des rechtlichen Verhältnisses zwischen der Eigentümergemeinschaft und dem Verwalter durch die nach Miteigentumsanteilen zu berechnende Mehrheit der Wohnungseigentümer,“
  * § 18 Abs 3 Z 1 lit c: „bei Bestellung eines Eigentümervertreters nach § 22 in dem von der Interessenkollision betroffenen Geschäftsbereich nur durch den Eigentümervertreter;“
  * § 18 Abs 3 Z 2 Satz 1: „wenn kein Verwalter bestellt ist,“
  * § 18 Abs 3 Z 2 lit a: „durch die nach Miteigentumsanteilen zu berechnende Mehrheit der Wohnungseigentümer,“
  * § 18 Abs 3 Z 2 lit b: „bei Bestellung eines vorläufigen Verwalters nach § 23 nur durch diesen.“
  * § 18 Abs 4 Satz 1: „Ein gegen die Eigentümergemeinschaft ergangener Exekutionstitel kann nur in die Rücklage (§ 31) oder in die von den Wohnungseigentümern geleisteten oder geschuldeten Zahlungen für Aufwendungen (§ 32) vollstreckt werden.“
  * § 18 Abs 4 Satz 2: „Soweit die Forderung durch eine solche Exekution nicht hereingebracht werden kann, haften die Wohnungseigentümer für den Ausfall im Verhältnis ihrer Miteigentumsanteile.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 22. Dezember 2026, Justiz (RIS), mit Text, erste 10 Treffer: § 18 (39). Nicht abgefragt: VwGH und VfGH. Gelesen und gerechnet:

* RS0108020 (§ 18 Abs 1, zu § 13c WEG 1975): »Die Wohnungseigentümergemeinschaft gemäß § 13c WEG besitzt Quasirechtspersönlichkeit nur in Angelegenheiten der Verwaltung der Liegenschaft.« (Lesart, weil zum alten Recht).
* RS0135341 (§ 18 Abs 1): »Auch der Abschluss eines Bestandvertrags über einen Teil eines Nachbargrundstücks kann eine Verwaltungsmaßnahme sein«.
* RS0119208 (§ 18 Abs 2): »die Eigentümergemeinschaft ist insofern nicht anspruchsberechtigt.« (ohne Abtretung).
* RS0122296 (§ 18 Abs 3): »Die Möglichkeit einer Beauftragung (Bevollmächtigung) eines Dritten beziehungsweise eines Wohnungseigentümers durch die Eigentümergemeinschaft«.

Nicht übernommen:
* RS0013430, RS0013431, RS0013213 (Willensbildung der Miteigentümer bei Gewährleistung und Schadenersatz, WEG 1975): alte Rechtslage, Verfahren der Willensbildung.
* RS0082907, RS0108157, RS0108158 (Klagsbefugnis einzelner Wohnungseigentümer und Mehrheitsbeschluss, WEG 1975; untereinander mit Einschränkungen): betreffen die Befugnis der Eigentümer, nicht § 18 Abs 2 des WEG 2002; nicht als Spannung geführt, weil sie zum alten Recht ergingen.
* RS0109188 (Abgrenzung der Verwaltungshandlung von Gebrauch und Verfügung): Wertungskriterium, das als Eingabe geführt wird.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 18 Abs 1 Satz 2: ‚ist … örtlich zuständig‘ sagt nicht ‚ausschließlich‘; ob ein anderes Gericht ausgeschlossen ist, führt das Modell als Eingabe.
* § 18 Abs 1 Satz 1 sagt nicht ausdrücklich, dass die Rechtsfähigkeit auf Verwaltungsangelegenheiten beschränkt ist.
* § 18 Abs 3 Z 1: Verhältnis zum Verwalter und Kollisionsbereich können zusammentreffen; das ‚nur‘ der lit c geht vor.

## Befunde

* **Gericht am Ort der Liegenschaft (`Eigentuemergemeinschaft.gericht_beispiele`):** Ob es bei Klagen gegen die Gemeinschaft ausschließlich
  zuständig ist, ist Eingabe.
* **Alle Vertreter (`Eigentuemergemeinschaft.vertreter_beispiele`):** Verwalter, Mehrheit, Eigentümervertreter, vorläufiger Verwalter.
* **Nur Rücklage und Zahlungen (`Eigentuemergemeinschaft.vollstreckbar_beispiele`).**
* **Ausfall nach Anteilen (`ausfall_beispiele`):** Die Wohnungseigentümer haften für das Uneinbringliche im Verhältnis ihrer Anteile (abgerundet); solange es nicht feststeht, ist offen.

**Annahmen:** Anteile als ganze Zahlen; der Ausfall wird abgerundet verteilt (`ABGB.Miteigentum.verteile`), der Rest bleibt unverteilt. Der Vorrang des § 27 (Vorzugspfandrecht) gehört zu einem späteren Paket.

## Mutationstest

`tools/mutiere.py`, `-j 2`, 22. Dezember 2026: 48 Mutanten, 46 gültig, 46 getötet, 0 überlebt, 2 ungültig; kein Satz ohne brechenden Mutanten.

## Nicht modelliert

* Die Exekution selbst und die Frage, ob eine Forderung hereinzubringen ist (Eingabe).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 18 WEG 2002, OGH RS0119208, RS0108020, RS0122296, RS0135341 | `rechtsfaehig_beispiele`, `Eigentuemergemeinschaft.gericht_beispiele`, `Eigentuemergemeinschaft.vertreter_beispiele`, `Eigentuemergemeinschaft.vollstreckbar_beispiele`, `ausfall_beispiele`

namespace AustrianLawLean.WEG.Eigentuemergemeinschaft

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## § 18 Abs 1: Rechtsfähigkeit, Gericht, Forderungen -/

/-- § 18 Abs 1 Satz 1: Kann die Eigentümergemeinschaft in der Angelegenheit Rechte erwerben, Verbindlichkeiten eingehen, klagen und geklagt werden?
    In Angelegenheiten der Verwaltung ja. Ob die Fähigkeit auf sie beschränkt ist, sagt der Text nicht; RS0108020 (zu § 13c WEG 1975) sagt
    „nur“: das ist die Lesart `nurVerwaltung`.

    @key p18/abs1/satz1 -/
def rechtsfaehig (verwaltungsangelegenheit nurVerwaltung : Wertung) : Wertung :=
  match verwaltungsangelegenheit, nurVerwaltung with
  | .ja, _ => .ja
  | .nein, .ja => .nein
  | _, _ => .offen

/-- Verwaltung: ja; keine Verwaltung: unter der Lesart des Rechtssatzes nein, sonst offen; ob es Verwaltung ist, kann offen bleiben. -/
theorem rechtsfaehig_beispiele :
    rechtsfaehig .ja .offen = .ja ∧ rechtsfaehig .nein .ja = .nein ∧ rechtsfaehig .nein .offen = .offen ∧
    rechtsfaehig .nein .nein = .offen ∧ rechtsfaehig .offen .ja = .offen := by decide

/-- RS0135341: Der Abschluss eines Bestandvertrags über einen Teil eines Nachbargrundstücks kann eine Verwaltungsmaßnahme sein, wenn er im
    Gemeinschaftsinteresse liegt, ausreichend auf die Liegenschaft bezogen ist und in keine dingliche Rechtsposition eingreift. „Kann … sein“:
    Ist eines nicht bejaht, ist offen. -/
def nachbarbestandIstVerwaltung (gemeinschaftsinteresse bezug keinEingriff : Wertung) : Wertung :=
  if gemeinschaftsinteresse = .ja ∧ bezug = .ja ∧ keinEingriff = .ja then .ja else .offen

/-- Alle drei bejaht: ja; sonst offen. -/
theorem nachbarbestand_beispiele :
    nachbarbestandIstVerwaltung .ja .ja .ja = .ja ∧ nachbarbestandIstVerwaltung .nein .ja .ja = .offen ∧
    nachbarbestandIstVerwaltung .ja .offen .ja = .offen ∧ nachbarbestandIstVerwaltung .ja .ja .nein = .offen := by decide

/-- Die Richtung der Klage. -/
inductive Klagerichtung where
  /-- Klage gegen die Eigentümergemeinschaft. -/
  | gegenEG
  /-- Klage der Eigentümergemeinschaft gegen einen Wohnungseigentümer. -/
  | egGegenEigentuemer
  deriving DecidableEq, Repr

/-- § 18 Abs 1 Satz 2 und 3: Ob das Gericht, in dessen Sprengel die Liegenschaft liegt (`sprengelDerLiegenschaft`), zuständig ist, oder ein anderes.
    Dieses Gericht ist in beiden Richtungen zuständig. Ob bei Klagen gegen die Eigentümergemeinschaft ein anderes ausgeschlossen ist, sagt der Text
    nicht („ist … zuständig“, nicht ‚ausschließlich‘): `ausschliesslich` ist die Antwort darauf, ohne sie ist offen. Die Klage der Gemeinschaft gegen
    einen Wohnungseigentümer kann „auch“ dort erhoben werden: ein anderes Gericht ist dafür nicht ausgeschlossen.

    @key p18/abs1/satz2
    @key p18/abs1/satz3 -/
def gerichtZustaendig (r : Klagerichtung) (sprengelDerLiegenschaft : Bool) (ausschliesslich : Wertung := .offen) : Wertung :=
  if sprengelDerLiegenschaft then .ja
  else match r, ausschliesslich with
    | .gegenEG, .ja => .nein
    | _, _ => .offen

/-- Im Sprengel immer; außerhalb offen, gegen die Gemeinschaft nur dann nein, wenn die Zuständigkeit als ausschließlich angenommen wird. -/
theorem gericht_beispiele :
    gerichtZustaendig .gegenEG true = .ja ∧ gerichtZustaendig .gegenEG false = .offen ∧
    gerichtZustaendig .gegenEG false .ja = .nein ∧ gerichtZustaendig .gegenEG false .nein = .offen ∧
    gerichtZustaendig .egGegenEigentuemer true = .ja ∧ gerichtZustaendig .egGegenEigentuemer false = .offen ∧
    gerichtZustaendig .egGegenEigentuemer false .ja = .offen := by decide

/-- § 18 Abs 1 Satz 4: Eine Forderung gegen die Gemeinschaft gegen einen einzelnen Wohnungseigentümer: nur nach Abs 4 Satz 2 (Ausfall) und nur durch
    gesonderte Klage. `ausfallNachAbs4`: die Forderung ist durch Exekution nach Abs 4 Satz 1 nicht hereinzubringen.

    @key p18/abs1/satz4 -/
def gegenEinzelnenEigentuemer (ausfallNachAbs4 gesonderteKlage : Bool) : Bool :=
  ausfallNachAbs4 && gesonderteKlage

/-- Beides ist nötig. -/
theorem gesondert_beispiele :
    gegenEinzelnenEigentuemer true true = true ∧ gegenEinzelnenEigentuemer true false = false ∧
    gegenEinzelnenEigentuemer false true = false := by decide

/-! ## § 18 Abs 2: Abtretung von Ansprüchen -/

/-- Welche Art von Anspruch abgetreten werden soll. -/
inductive Anspruch18 where
  /-- Unterlassungsanspruch, der aus dem Miteigentum erfließt. -/
  | unterlassungAusMiteigentum
  /-- Gewährleistungsanspruch, der die Liegenschaft betrifft. -/
  | gewaehrleistungLiegenschaft
  /-- Schadenersatzanspruch, der die Liegenschaft betrifft. -/
  | schadenersatzLiegenschaft
  | sonstiger
  deriving DecidableEq, Repr

/-- Ob § 18 Abs 2 Satz 1 die Abtretung deckt. -/
inductive Abtretbarkeit where
  | gedeckt
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 18 Abs 2 Satz 1.

    @key p18/abs2/satz1 -/
def abtretbar : Anspruch18 → Abtretbarkeit
  | .sonstiger => .nichtGeregelt
  | _ => .gedeckt

/-- Die drei genannten Arten sind abtretbar. -/
theorem abtretbar_beispiele :
    abtretbar .unterlassungAusMiteigentum = .gedeckt ∧ abtretbar .gewaehrleistungLiegenschaft = .gedeckt ∧
    abtretbar .schadenersatzLiegenschaft = .gedeckt ∧ abtretbar .sonstiger = .nichtGeregelt := by decide

/-- Wer den Anspruch innehat (RS0119208: ohne Abtretung die Wohnungseigentümer, die Gemeinschaft ist nicht anspruchsberechtigt). -/
inductive Inhaber where
  | wohnungseigentuemer
  | eigentuemergemeinschaft
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 18 Abs 2 Satz 1: Durch die Abtretung erwirbt die Gemeinschaft den Anspruch. -/
def anspruchsinhaber (a : Anspruch18) (abgetreten : Bool) : Inhaber :=
  if !abgetreten then .wohnungseigentuemer
  else if abtretbar a = .gedeckt then .eigentuemergemeinschaft
  else .nichtGeregelt

/-- Ohne Abtretung beim Eigentümer, mit ihr bei der Gemeinschaft, für andere Ansprüche nicht geregelt. -/
theorem inhaber_beispiele :
    anspruchsinhaber .gewaehrleistungLiegenschaft false = .wohnungseigentuemer ∧
    anspruchsinhaber .gewaehrleistungLiegenschaft true = .eigentuemergemeinschaft ∧
    anspruchsinhaber .sonstiger true = .nichtGeregelt := by decide

/-- § 18 Abs 2 Satz 2: Der betreffende Wohnungseigentümer kann den abgetretenen Anspruch für die Gemeinschaft geltend machen, wenn sie ihn nicht
    verfolgt und dadurch eine Frist abzulaufen droht. „Kann … so“: ohne diese Voraussetzungen ist offen.

    @key p18/abs2/satz2 -/
def eigentuemerDarfGeltendMachen (abgetreten betreffend gemeinschaftUnterlaesst : Bool) (fristDroht : Wertung) : Wertung :=
  if abgetreten && betreffend && gemeinschaftUnterlaesst then fristDroht else .offen

/-- Mit allen Voraussetzungen entscheidet, ob die Frist droht; sonst offen. -/
theorem geltendmachung_beispiele :
    eigentuemerDarfGeltendMachen true true true .ja = .ja ∧ eigentuemerDarfGeltendMachen true true true .nein = .nein ∧
    eigentuemerDarfGeltendMachen true true true .offen = .offen ∧ eigentuemerDarfGeltendMachen false true true .ja = .offen ∧
    eigentuemerDarfGeltendMachen true false true .ja = .offen ∧ eigentuemerDarfGeltendMachen true true false .ja = .offen := by decide

/-! ## § 18 Abs 3: Vertretung -/

/-- Wer die Gemeinschaft vertritt. -/
inductive Vertreter where
  | verwalter
  /-- Die nach Miteigentumsanteilen berechnete Mehrheit der Wohnungseigentümer. -/
  | mehrheit
  /-- Der Eigentümervertreter nach § 22. -/
  | eigentuemervertreter
  /-- Der vorläufige Verwalter nach § 23. -/
  | vorlaeufigerVerwalter
  deriving DecidableEq, Repr

/-- Die Lage der Vertretungsfrage. -/
structure Vertretungslage where
  /-- Ein Verwalter ist bestellt. -/
  verwalter : Bool
  /-- Es geht um das rechtliche Verhältnis zwischen Gemeinschaft und Verwalter. -/
  verhaeltnisZumVerwalter : Bool
  /-- Ein Eigentümervertreter ist bestellt. -/
  eigentuemervertreter : Bool
  /-- Die Angelegenheit liegt in dem von der Interessenkollision betroffenen Geschäftsbereich. -/
  imKollisionsbereich : Bool
  /-- Ein vorläufiger Verwalter ist bestellt. -/
  vorlaeufigerVerwalter : Bool
  deriving DecidableEq, Repr

/-- § 18 Abs 3 Z 1 und 2: Mit Verwalter vertritt er, im Verhältnis zu ihm die Mehrheit, im Kollisionsbereich „nur“ der Eigentümervertreter (er geht
    daher lit b vor); ohne Verwalter die Mehrheit, mit vorläufigem Verwalter „nur“ dieser.

    @key p18/abs3/satz1
    @key p18/abs3/z1/satz1
    @key p18/abs3/z1/lita
    @key p18/abs3/z1/litb
    @key p18/abs3/z1/litc
    @key p18/abs3/z2/satz1
    @key p18/abs3/z2/lita
    @key p18/abs3/z2/litb -/
def vertreter (l : Vertretungslage) : Vertreter :=
  if l.verwalter then
    if l.eigentuemervertreter && l.imKollisionsbereich then .eigentuemervertreter
    else if l.verhaeltnisZumVerwalter then .mehrheit
    else .verwalter
  else if l.vorlaeufigerVerwalter then .vorlaeufigerVerwalter
  else .mehrheit

/-- Alle vier Vertreter; der Eigentümervertreter geht dem Verhältnis zum Verwalter vor; ohne Kollision vertritt der Verwalter trotz bestellten
    Eigentümervertreters. -/
theorem vertreter_beispiele :
    vertreter ⟨true, false, false, false, false⟩ = .verwalter ∧ vertreter ⟨true, true, false, false, false⟩ = .mehrheit ∧
    vertreter ⟨true, true, true, true, false⟩ = .eigentuemervertreter ∧ vertreter ⟨true, false, true, false, false⟩ = .verwalter ∧
    vertreter ⟨true, false, false, true, false⟩ = .verwalter ∧ vertreter ⟨false, false, false, false, false⟩ = .mehrheit ∧
    vertreter ⟨false, false, false, false, true⟩ = .vorlaeufigerVerwalter ∧ vertreter ⟨false, true, true, true, false⟩ = .mehrheit := by
  decide

/-- Die Mehrheit „nach Miteigentumsanteilen“ ist mehr als die Hälfte aller Anteile (`WEG.Beschluss.mehrheitAller`). -/
def mehrheitVertritt (gesamt zustimmend : Nat) : Bool := Beschluss.mehrheitAller gesamt zustimmend

/-- Genau die Hälfte genügt nicht. -/
theorem mehrheit_beispiele : mehrheitVertritt 100 50 = false ∧ mehrheitVertritt 100 51 = true := by decide

/-- RS0122296: Die Beauftragung eines Dritten oder eines Wohnungseigentümers mit eng begrenzten Tätigkeiten durch die Mehrheit ist durch § 18 Abs 3
    nicht ausgeschlossen. -/
def beauftragungNichtAusgeschlossen (mehrheitsbeschluss : Bool) (engBegrenzt : Wertung) : Wertung :=
  if mehrheitsbeschluss && engBegrenzt = .ja then .ja else .offen

/-- Mehrheit und enge Begrenzung: nicht ausgeschlossen; sonst offen. -/
theorem beauftragung_beispiele :
    beauftragungNichtAusgeschlossen true .ja = .ja ∧ beauftragungNichtAusgeschlossen false .ja = .offen ∧
    beauftragungNichtAusgeschlossen true .nein = .offen := by decide

/-! ## § 18 Abs 4: Exekution und Ausfallhaftung -/

/-- Die Vermögensstücke, in die ein Titel gegen die Gemeinschaft vollstreckt werden könnte. -/
inductive Vermoegen where
  /-- Rücklage (§ 31). -/
  | ruecklage
  /-- Von Wohnungseigentümern geleistete Zahlungen für Aufwendungen (§ 32). -/
  | geleisteteZahlungen
  /-- Von ihnen geschuldete Zahlungen für Aufwendungen. -/
  | geschuldeteZahlungen
  | anderes
  deriving DecidableEq, Repr

/-- § 18 Abs 4 Satz 1: „nur“ in diese drei.

    @key p18/abs4/satz1 -/
def vollstreckbarIn : Vermoegen → Bool
  | .anderes => false
  | _ => true

/-- In die Rücklage und die Zahlungen, sonst nicht. -/
theorem vollstreckbar_beispiele :
    vollstreckbarIn .ruecklage = true ∧ vollstreckbarIn .geleisteteZahlungen = true ∧ vollstreckbarIn .geschuldeteZahlungen = true ∧
    vollstreckbarIn .anderes = false := by decide

/-- § 18 Abs 4 Satz 2: Soweit die Forderung so nicht hereingebracht werden kann, haften die Wohnungseigentümer im Verhältnis ihrer Miteigentumsanteile
    (`ABGB.Miteigentum.verteile`, abgerundet). `uneinbringlich` ist der so nicht hereinzubringende Teil in Cent, `none`, solange das nicht feststeht
    (dann ist offen); verteilt wird höchstens die Forderung.

    @key p18/abs4/satz2 -/
def ausfallAnteile (forderung : Nat) (uneinbringlich : Option Nat) (anteile : List Nat) : Option (List Nat) :=
  uneinbringlich.map fun u => ABGB.Miteigentum.verteile (min u forderung) anteile

/-- 600 von 1 000 sind nicht hereinzubringen, Anteile 1 und 2: 200 und 400; ist nichts uneinbringlich, haftet niemand; mehr als die Forderung wird nicht
    verteilt; ohne Feststellung offen. -/
theorem ausfall_beispiele :
    ausfallAnteile 1000 (some 600) [1, 2] = some [200, 400] ∧ ausfallAnteile 1000 (some 0) [1, 2] = some [0, 0] ∧
    ausfallAnteile 1000 (some 1500) [1, 2] = some [333, 666] ∧ ausfallAnteile 700 (some 700) [1, 1, 5] = some [100, 100, 500] ∧
    ausfallAnteile 700 none [1, 1] = none := by decide

end AustrianLawLean.WEG.Eigentuemergemeinschaft
