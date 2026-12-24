import AustrianLawLean.UWG.Geschaeftspraktik
import AustrianLawLean.Grundlagen.Datum

/-!
# Besondere Fälle der Irreführung: Umweltaussagen, Rankings, Bewertungen, Verhaltenskodex (§ 2 Abs 3 bis 5 und 6a bis 6c, § 1 Abs 4 Z 12 und 14 UWG)

Fassung: RIS, UWG (Gesetzesnummer `10002665`), geltende Fassung am 24. Dezember 2026, CC BY 4.0. Titel des Gesetzes § 0 (`NOR40218109`), § 1 (`NOR40279746`), § 2 (`NOR40279748`). Frühere Fassungen von § 2: `NOR40091888`, `NOR40169932`, `NOR40245448`.

* **Wer mit „klimaneutral bis 2035“ wirbt,** braucht einen genauen, öffentlichen und von außen geprüften Plan. Sonst ist die Werbung irreführend.
* **Suchportale** müssen sagen, wonach sie die Treffer reihen. **Wer Bewertungen zeigt,** muss sagen, ob und wie er prüft, dass sie echt sind.
* **Dieselbe Marke mit schlechterem Inhalt** in einem anderen EU-Staat ist irreführend, wenn es dafür keinen sachlichen Grund gibt.
* **Alte Ware:** Wegen der neuen Umweltregeln kann man bis September 2029 nur bei Waren klagen, die nach dem 27. September 2026 in Verkehr gekommen sind.

Die allgemeinen Tatbestände und den Anspruch rechnet `UWG.Geschaeftspraktik`.

## Rechtsprechung

Abfrage am 24. Dezember 2026 nach Norm: § 2 736 (Justiz), davon § 2 Abs 3 13, Abs 4 4, Abs 5 5, Abs 6, 6a und 6b 0; VwGH: § 2 13; VfGH: § 2 1. Gelesen sind die Rechtssätze zu Abs 3 bis 6b.

* **OGH RS0127266** (zu § 2 Abs 3 Z 1): Für Ansprüche wegen Verwechslung ist »Verkehrsgeltung der Ausstattung bzw des zur Kennzeichnung der Waren oder Dienstleistungen verwendeten Kennzeichens erforderlich.«
* **OGH RS0124842:** Z 1 ist erfüllt, »wenn eine Produktverpackung, die geeignet ist, beim Verbraucher eine Herkunftsvorstellung auszulösen (also wettbewerbliche Eigenart besitzt), herkunftstäuschend nachgeahmt wird.« Hier genügt die wettbewerbliche Eigenart; RS0127266 verlangt Verkehrsgeltung. Der Gesetzestext nennt nur die Verwechslungsgefahr.
* **OGH RS0126780:** Ein Verstoß gegen Z 1 »kann von allen in § 14 Abs 1 und 2 UWG genannten Personen klageweise geltend gemacht werden«, nicht nur der nachgeahmte Mitbewerber.
* **OGH RS0124472** (zu Abs 4): Es kommt darauf an, »ob wesentliche Umstände verschwiegen werden, die der Durchschnittsverbraucher zu einer informierten geschäftlichen Entscheidung benötigt« und ob sich das auswirken kann; dabei ist »den allenfalls beschränkten Möglichkeiten zur Informationsvermittlung Rechnung zu tragen.«
* **OGH RS0124471:** Es genügt, dass die Werbung anlockt, auch wenn der Irrtum vor der endgültigen Entscheidung aufgeklärt wird.
* **OGH RS0132621** (zu Abs 5): Es macht »keinen Unterschied, in welchem (rechtmäßig zustande gekommenen) Unionsrechtsakt die jeweilige Informationsanforderung normiert ist.«
* **OGH RS0132620:** Ob eine Information »„vorenthalten“ wurde«, dazu enthält Abs 5 »keine Rechtsvermutung.«

**Materialien** (Auslegungshilfe): ErläutRV 528 BlgNR XXVIII. GP zu § 2 Abs 3 Z 4: Umweltaussagen über die Zukunft sollen untersagt werden, wenn sie ‚keine klaren, objektiven, öffentlich zugänglichen und überprüfbaren Verpflichtungen‘ haben. Zu Z 5: Es kommt darauf an, ob der Unternehmer etwas als Alleinstellungsmerkmal hervorhebt, das ‚nahezu allen Produkten in dieser Produktgruppe‘ fremd ist, etwa glutenfreies Wasser. ErläutRV 1530 BlgNR XXVII. GP zu Z 3: Zum Vergleich ‚sind […] mindestens zwei andere Mitgliedstaaten heranzuziehen‘; keine Irreführung, ‚wenn die Unterschiede für Verbraucher leicht zu erkennen sind bzw. diese über die Unterschiede informiert wurden‘. Zu Abs 6a: Webshops, ‚die nur eigene Produkte anbieten‘, sind nicht umfasst. Zu Abs 6b: Zur Prüfung der Bewertung selbst ist der Unternehmer ‚nicht verpflichtet‘.

## Befunde

* **Ein Baustein fehlt, und das Klimaversprechen ist irreführend** (`uwg_klimaversprechen`): Plan, messbare Ziele, unabhängige Prüfung und Veröffentlichung müssen alle vorliegen.
* **Bewertungen muss man nicht prüfen, aber das muss man sagen** (`uwg_ranking_bewertungen`): Auch die Auskunft „wir prüfen nicht“ erfüllt § 2 Abs 6b.
* **Ein Tag Unterschied bei alter Ware** (`uwg_alte_ware`): Ware, die genau am 27. September 2026 in Verkehr kam, ist bis 27. September 2029 vor Klagen wegen der neuen Regeln geschützt.

## Auslegung

* **Verwechslung** (§ 2 Abs 3 Z 1): Beide Rechtssätze verlangen, dass die Kunden in der Aufmachung einen Hinweis auf den Mitbewerber sehen. Ob dafür Verkehrsgeltung nötig ist oder Eigenart genügt, entscheidet das Modell nicht; es ist die Eingabe `bekannt`.
* **„in anderen Mitgliedstaaten“** (§ 2 Abs 3 Z 3): Der Text sagt nicht, wie viele es sein müssen. Die Materialien verlangen zwei. Bei nur einem anderen Staat antwortet das Modell `offen`.
* **§ 2 Abs 5 „sind … zu berücksichtigen“:** Fehlt im Medium der Platz oder die Zeit, zählt das mit, und auch, ob die Information anderswo steht. Wie viel, sagt der Text nicht. Das Modell antwortet dann immer `offen`.
* **‚Bis drei Jahre nach Inkrafttreten‘** (§ 44 Abs 16): Der letzte Tag ist der 27. September 2029.
* **Alle Fälle** des Abs 3 und 4 sind nur irreführend, wenn sie jemanden zu einer Entscheidung veranlassen können, die er sonst nicht getroffen hätte.

## Zeitlicher Bereich

* § 2 Abs 3 Z 1 und 2 gelten seit 12. Dezember 2007, Z 3 und Abs 6a und 6b seit 20. Juli 2022 (§ 44 Abs 13), Z 4 und 5, Abs 6c und § 1 Abs 4 Z 11 bis 17 seit 27. September 2026 (§ 44 Abs 16). Vor diesen Tagen antworten die Funktionen mit `none`.

## Nicht modelliert

* @nicht-modelliert p0: Titel und Änderungsverlauf des Gesetzes.
* @nicht-modelliert p1/abs4/z1-11, p1/abs4/z13, p1/abs4/z15-17: Begriffe ohne eigene Rechtsfolge; sie sind Eingaben oder im Text der Eingaben erklärt.
* @nicht-modelliert p1/abs6: Vorrang besonderer Regeln des Unionsrechts; welche das sind, sagt der Absatz nicht.
* Vorbeugende Klagen gegen Ware, die noch nicht in Verkehr ist: `warenansprueche` antwortet mit `none`.
* Der Anhang (schwarze Liste) mit den Verboten zu Siegeln und allgemeinen Umweltaussagen: siehe `UWG.SchwarzeListe`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 2 Abs 3 bis 5, 6a bis 6c, § 1 Abs 4 UWG (Umweltaussagen, zweierlei Qualität, Kodex, Rankings, Bewertungen, Übergang für alte Waren) | `uwg_verwechslung_und_kodex`, `uwg_zweierlei_qualitaet`, `uwg_klimaversprechen`, `uwg_irrelevanter_vorteil`, `uwg_ranking_bewertungen`, `uwg_ranking_fehlt_irrefuehrend`, `uwg_unklare_information`, `uwg_umweltaussage_und_siegel`, `uwg_alte_ware`

namespace AustrianLawLean.UWG.Irrefuehrung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder nicht ofBool)
open AustrianLawLean.UWG.Geschaeftspraktik (Praktik einordnung)

/-- Inkrafttreten der Fassung BGBl. I Nr. 110/2022. -/
def novelle2022 : Datum := ⟨2022, 7, 20⟩

/-- Inkrafttreten der Umweltregeln, Fassung BGBl. I Nr. 58/2026. -/
def novelle2026 : Datum := ⟨2026, 9, 27⟩

/-! ## Die besonderen Fälle des § 2 Abs 3 -/

/-- Ein Klimaversprechen oder eine andere Umweltaussage über die Zukunft (§ 2 Abs 3 Z 4). -/
structure Zukunftsaussage where
  /-- Es ist eine Umweltaussage über die künftige Leistung, gerichtet an Verbraucher. -/
  umweltaussage : Wertung
  /-- Dahinter stehen klare, objektive, öffentlich einsehbare und überprüfbare Verpflichtungen. -/
  verpflichtungen : Wertung
  /-- Sie stehen in einem detaillierten und realistischen Plan mit messbaren Zielen, Terminen und den nötigen Mitteln. -/
  plan : Wertung
  /-- Ein unabhängiger externer Sachverständiger prüft den Plan regelmäßig. -/
  externGeprueft : Wertung
  /-- Verbraucher können seine Ergebnisse einsehen. -/
  ergebnisseOeffentlich : Wertung
  deriving DecidableEq, Repr

/-- Die besonderen Fälle des § 2 Abs 3. -/
inductive Fall where
  /-- Z 1: Verwechslung mit dem Produkt oder Kennzeichen eines Mitbewerbers. `bekannt`: Die Kunden sehen in dessen Aufmachung oder Zeichen einen Hinweis auf ihn (OGH RS0127266). -/
  | verwechslung (bekannt gefahr : Wertung)
  /-- Z 2: Verstoß gegen einen Verhaltenskodex. `eindeutig`: klare, nachprüfbare Verpflichtung, nicht nur eine Absicht. `hinweis`: Der Unternehmer wirbt damit, an den Kodex gebunden zu sein. -/
  | kodex (verstoss eindeutig hinweis : Wertung)
  /-- Z 3: Eine Ware wird als identisch mit der in `andereStaaten` anderen Mitgliedstaaten verkauft, ist aber wesentlich anders. -/
  | zweierleiQualitaet (andereStaaten : Nat) (alsIdentisch wesentlichAnders gerechtfertigt : Wertung)
  /-- Z 4: Umweltaussage über die Zukunft. -/
  | zukunft (a : Zukunftsaussage)
  /-- Z 5: Werbung mit einem Vorteil. `ausMerkmal`: Er ergibt sich aus einem Merkmal des Produkts oder der Geschäftstätigkeit. -/
  | vorteil (irrelevant ausMerkmal : Wertung)
  deriving DecidableEq, Repr

/-- § 2 Abs 3: Ist die Praktik nach diesem Fall irreführend? `veranlasst`: Sie kann jemanden zu einer Entscheidung bringen, die er sonst nicht getroffen hätte. `none`: Der Fall gilt an diesem Tag noch nicht; Abs 1 kann trotzdem erfüllt sein.
    * @key p2/abs3 -/
def Fall.irrefuehrend (f : Fall) (veranlasst : Wertung) (tag : Datum) : Option Wertung :=
  let (ab, erfuellt) : Datum × Wertung := match f with
    | .verwechslung b g => (⟨2007, 12, 12⟩, und b g)
    | .kodex v e h => (⟨2007, 12, 12⟩, und v (und e h))
    | .zweierleiQualitaet n i w g => (novelle2022, und (if n = 0 then .nein else if n = 1 then .offen else .ja) (und i (und w (nicht g))))
    | .zukunft a => (novelle2026, und a.umweltaussage (nicht (und a.verpflichtungen (und a.plan (und a.externGeprueft a.ergebnisseOeffentlich)))))
    | .vorteil i m => (novelle2026, und i (nicht m))
  if Datum.lt tag ab then none else some (und erfuellt veranlasst)

/-- Wer mit einem Kodex wirbt und eine klare Pflicht daraus bricht, führt irre. Eine bloße Absichtserklärung zählt nicht. -/
theorem uwg_verwechslung_und_kodex :
    let t : Datum := ⟨2026, 11, 3⟩
    (Fall.kodex .ja .ja .ja).irrefuehrend .ja t = some .ja ∧ (Fall.kodex .ja .nein .ja).irrefuehrend .ja t = some .nein ∧ (Fall.kodex .ja .ja .nein).irrefuehrend .ja t = some .nein ∧ (Fall.kodex .nein .ja .ja).irrefuehrend .ja t = some .nein ∧
    (Fall.verwechslung .ja .ja).irrefuehrend .ja t = some .ja ∧ (Fall.verwechslung .ja .ja).irrefuehrend .nein t = some .nein ∧ (Fall.verwechslung .ja .nein).irrefuehrend .ja t = some .nein ∧ (Fall.verwechslung .nein .ja).irrefuehrend .ja t = some .nein ∧
    (Fall.verwechslung .ja .ja).irrefuehrend .ja ⟨2007, 12, 12⟩ = some .ja ∧ (Fall.verwechslung .ja .ja).irrefuehrend .ja ⟨2007, 12, 11⟩ = none ∧ (Fall.kodex .ja .ja .ja).irrefuehrend .ja ⟨2007, 12, 12⟩ = some .ja ∧ (Fall.kodex .ja .ja .ja).irrefuehrend .ja ⟨2007, 12, 11⟩ = none := by
  decide

/-- Eine Schokocreme enthält in Österreich weniger Nüsse als unter derselben Marke in Deutschland und Frankreich: irreführend, außer es gibt einen sachlichen Grund. Bei nur einem anderen Staat ist es offen. -/
theorem uwg_zweierlei_qualitaet :
    let t : Datum := ⟨2026, 11, 3⟩
    (Fall.zweierleiQualitaet 2 .ja .ja .nein).irrefuehrend .ja t = some .ja ∧ (Fall.zweierleiQualitaet 2 .ja .ja .ja).irrefuehrend .ja t = some .nein ∧ (Fall.zweierleiQualitaet 1 .ja .ja .nein).irrefuehrend .ja t = some .offen ∧ (Fall.zweierleiQualitaet 0 .ja .ja .nein).irrefuehrend .ja t = some .nein ∧ (Fall.zweierleiQualitaet 2 .nein .ja .nein).irrefuehrend .ja t = some .nein ∧ (Fall.zweierleiQualitaet 2 .ja .nein .nein).irrefuehrend .ja t = some .nein ∧
    (Fall.zweierleiQualitaet 2 .ja .ja .nein).irrefuehrend .ja ⟨2022, 7, 20⟩ = some .ja ∧ (Fall.zweierleiQualitaet 2 .ja .ja .nein).irrefuehrend .ja ⟨2022, 7, 19⟩ = none := by
  decide

/-- „Klimaneutral bis 2035“, ohne dass jemand von außen den Plan prüft. -/
def klimaneutral2035 : Zukunftsaussage := ⟨.ja, .ja, .ja, .nein, .ja⟩

/-- Das Versprechen ohne externe Prüfung ist irreführend, mit allen Bausteinen nicht. Fehlt ein anderer Baustein, ist es das auch. Vor dem 27. September 2026 galt diese Regel nicht. -/
theorem uwg_klimaversprechen :
    let t : Datum := ⟨2026, 9, 27⟩
    let gut := { klimaneutral2035 with externGeprueft := .ja }
    (Fall.zukunft klimaneutral2035).irrefuehrend .ja t = some .ja ∧ (Fall.zukunft gut).irrefuehrend .ja t = some .nein ∧ (Fall.zukunft { gut with verpflichtungen := .nein }).irrefuehrend .ja t = some .ja ∧ (Fall.zukunft { gut with plan := .nein }).irrefuehrend .ja t = some .ja ∧ (Fall.zukunft { gut with ergebnisseOeffentlich := .nein }).irrefuehrend .ja t = some .ja ∧ (Fall.zukunft { gut with plan := .offen }).irrefuehrend .ja t = some .offen ∧
    (Fall.zukunft { klimaneutral2035 with umweltaussage := .nein }).irrefuehrend .ja t = some .nein ∧ (Fall.zukunft klimaneutral2035).irrefuehrend .nein t = some .nein ∧ (Fall.zukunft klimaneutral2035).irrefuehrend .ja ⟨2026, 9, 26⟩ = none := by
  decide

/-- ‚Glutenfreies Mineralwasser‘ ist seit 27. September 2026 irreführend, wenn es Kunden beeinflussen kann: Wasser enthält nie Gluten. -/
theorem uwg_irrelevanter_vorteil :
    (Fall.vorteil .ja .nein).irrefuehrend .ja ⟨2026, 9, 27⟩ = some .ja ∧ (Fall.vorteil .ja .nein).irrefuehrend .ja ⟨2026, 9, 26⟩ = none ∧ (Fall.vorteil .nein .nein).irrefuehrend .ja ⟨2026, 9, 27⟩ = some .nein ∧ (Fall.vorteil .ja .ja).irrefuehrend .ja ⟨2026, 9, 27⟩ = some .nein := by
  decide

/-! ## Wesentliche Informationen (§ 2 Abs 4 bis 6c) -/

/-- Ein Angebot im Netz, das bestimmte Informationen geben muss. -/
inductive Dienst where
  /-- Abs 6a: Suche nach Produkten. `fremdeAnbieter`: von verschiedenen Unternehmern oder von Verbrauchern, nicht nur aus dem eigenen Sortiment. `parameter`: Die Hauptkriterien der Reihung stehen da. `gewichtung`: Auch ihre Gewichtung. `leichtZugaenglich`: direkt von der Trefferseite aus. -/
  | suche (fremdeAnbieter parameter gewichtung leichtZugaenglich : Bool)
  /-- Abs 6b: Verbraucherbewertungen. `sagtObUndWieGeprueft`: Der Unternehmer sagt, ob und wie er prüft, dass sie von echten Käufern stammen. -/
  | bewertungen (sagtObUndWieGeprueft : Bool)
  /-- Abs 6c: Vergleich nach ökologischen oder sozialen Merkmalen oder Haltbarkeit. `methode`, `produkteUndAnbieter`, `aktualisierung`: Darüber informiert der Dienst. -/
  | nachhaltigkeitsvergleich (methode produkteUndAnbieter aktualisierung : Bool)
  deriving DecidableEq, Repr

/-- § 2 Abs 6a bis 6c: Fehlt eine wesentliche Information? `none`: Die Pflicht gibt es an diesem Tag noch nicht.
    * @key p2/abs6a/satz1-2
    * @key p2/abs6b
    * @key p2/abs6c -/
def Dienst.informationFehlt (d : Dienst) (tag : Datum) : Option Bool :=
  let (ab, fehlt) : Datum × Bool := match d with
    | .suche f p g l => (novelle2022, f && !(p && g && l))
    | .bewertungen s => (novelle2022, !s)
    | .nachhaltigkeitsvergleich m p a => (novelle2026, !(m && p && a))
  if Datum.lt tag ab then none else some fehlt

/-- Ein Hotelportal muss offenlegen, wonach es reiht und wie stark. Ein Webshop mit nur eigener Ware nicht. Wer Bewertungen zeigt, muss sagen, ob er sie prüft. Diese Pflichten gelten seit 20. Juli 2022, jene für Vergleiche nach Umweltmerkmalen seit 27. September 2026. -/
theorem uwg_ranking_bewertungen :
    let t : Datum := ⟨2026, 11, 3⟩
    (Dienst.suche true true true true).informationFehlt t = some false ∧ (Dienst.suche true false true true).informationFehlt t = some true ∧ (Dienst.suche true true false true).informationFehlt t = some true ∧ (Dienst.suche true true true false).informationFehlt t = some true ∧ (Dienst.suche false false false false).informationFehlt t = some false ∧
    (Dienst.bewertungen true).informationFehlt t = some false ∧ (Dienst.bewertungen false).informationFehlt ⟨2022, 7, 20⟩ = some true ∧ (Dienst.bewertungen false).informationFehlt ⟨2022, 7, 19⟩ = none ∧ (Dienst.suche true false false false).informationFehlt ⟨2022, 7, 20⟩ = some true ∧ (Dienst.suche true false false false).informationFehlt ⟨2022, 7, 19⟩ = none ∧
    (Dienst.nachhaltigkeitsvergleich true true true).informationFehlt t = some false ∧ (Dienst.nachhaltigkeitsvergleich false true true).informationFehlt t = some true ∧ (Dienst.nachhaltigkeitsvergleich true false true).informationFehlt t = some true ∧ (Dienst.nachhaltigkeitsvergleich true true false).informationFehlt ⟨2026, 9, 27⟩ = some true ∧ (Dienst.nachhaltigkeitsvergleich true true false).informationFehlt ⟨2026, 9, 26⟩ = none := by
  decide

/-- § 2 Abs 4 Z 1 und Abs 5: Wird eine wesentliche Information vorenthalten? `wesentlich`: Der Kunde braucht sie für seine Entscheidung. `unionsrecht`: Das EU-Recht schreibt sie für Werbung vor; dann gilt sie immer als wesentlich. `platzFehlt`: Das Medium lässt dafür zu wenig Platz oder Zeit; das ist zu berücksichtigen, auch ob die Information anderswo steht. Dann ist das Ergebnis `offen`.
    * @key p2/abs4/z1
    * @key p2/abs5/satz1-2 -/
def vorenthalten (wesentlich unionsrecht genannt : Wertung) (platzFehlt : Bool) : Wertung :=
  und (oder wesentlich unionsrecht) (und (nicht genannt) (if platzFehlt then .offen else .ja))

/-- § 2 Abs 4 Z 2 und Abs 5: Ist eine wesentliche Information (`wesentlich`, `unionsrecht` wie bei `vorenthalten`) zwar vorhanden, aber versteckt, unklar oder zu spät? Oder erkennt man nicht, dass es Werbung ist? `ausUmstaenden`: Der kommerzielle Zweck ergibt sich schon aus den Umständen.
    * @key p2/abs4/z2 -/
def verschleiert (wesentlich unionsrecht verstecktUnklarOderSpaet zweckNichtKenntlich ausUmstaenden : Wertung) : Wertung :=
  oder (und (oder wesentlich unionsrecht) verstecktUnklarOderSpaet) (und zweckNichtKenntlich (nicht ausUmstaenden))

/-- § 2 Abs 4: Ist die Praktik wegen fehlender oder verschleierter Information irreführend?
    * @key p2/abs4/satz1
    * @key p2/abs4/s1 -/
def irrefuehrendAbs4 (vorenthalten verschleiert veranlasst : Wertung) : Wertung := und (oder vorenthalten verschleiert) veranlasst

/-- Unmarkierte Werbung einer Influencerin ist irreführend, wenn man den Werbezweck nicht erkennt. Kleingedrucktes, das niemand lesen kann, hilft nicht. Passt eine Information nicht auf das Plakat, ist es offen, auch wenn sie auf der Website steht. -/
theorem uwg_unklare_information :
    irrefuehrendAbs4 .nein (verschleiert .nein .nein .nein .ja .nein) .ja = .ja ∧ verschleiert .nein .nein .nein .ja .ja = .nein ∧ verschleiert .ja .nein .ja .nein .nein = .ja ∧ verschleiert .nein .ja .ja .nein .nein = .ja ∧ verschleiert .nein .nein .ja .nein .nein = .nein ∧ verschleiert .ja .nein .nein .nein .nein = .nein ∧
    vorenthalten .ja .nein .nein false = .ja ∧ vorenthalten .nein .ja .nein false = .ja ∧ vorenthalten .nein .nein .nein false = .nein ∧ vorenthalten .ja .nein .ja false = .nein ∧ vorenthalten .ja .nein .nein true = .offen ∧ vorenthalten .ja .nein .ja true = .nein ∧
    irrefuehrendAbs4 .ja .nein .ja = .ja ∧ irrefuehrendAbs4 .ja .nein .nein = .nein := by
  decide

/-- Verschweigt ein Portal, wonach es reiht, und kann das Kunden beeinflussen, ist das nach `Geschaeftspraktik.einordnung` irreführend. Ohne Einfluss auf eine Entscheidung ist es das nicht. -/
theorem uwg_ranking_fehlt_irrefuehrend :
    let fehlt := ofBool (((Dienst.suche true false false false).informationFehlt ⟨2026, 11, 3⟩).getD false)
    let p : Praktik := { sonstWesentlichesFehlt := fehlt, veranlasstEntscheidung := true }
    einordnung p = .irrefuehrend ∧ einordnung { p with veranlasstEntscheidung := false } = .keinTatbestandErfuellt := by
  decide

/-! ## Begriffe zu Umwelt und Siegeln (§ 1 Abs 4) -/

/-- § 1 Abs 4 Z 12: Ist das eine „allgemeine Umweltaussage“, etwa „umweltfreundlich“? `aufSiegel`: Sie steht auf einem Nachhaltigkeitssiegel. `naeherErklaert`: Im selben Medium steht klar und hervorgehoben, was gemeint ist.
    * @key p1/abs4/z12 -/
def allgemeineUmweltaussage (umweltaussage : Wertung) (inWorten aufSiegel : Bool) (naeherErklaert : Wertung) : Wertung :=
  und umweltaussage (und (ofBool (inWorten && !aufSiegel)) (nicht naeherErklaert))

/-- § 1 Abs 4 Z 14: Ist das System hinter einem Siegel ein „Zertifizierungssystem“? `durchDritte`: Dritte prüfen und zertifizieren, dass Produkt, Verfahren oder Betrieb die Anforderungen erfüllt. `oeffentlich`: Die Bedingungen sind öffentlich einsehbar. `allenOffen` (lit a): Es steht allen geeigneten Unternehmern zu fairen Bedingungen offen. `gemeinsamErarbeitet` (lit b): Die Anforderungen sind mit Sachverständigen und Interessenträgern abgesprochen. `beiVerstoessen` (lit c): Es gibt ein Verfahren für Verstöße, und das Siegel kann entzogen oder ausgesetzt werden. `unabhaengigUeberwacht` (lit d): Ein kompetenter, unabhängiger Dritter überwacht in einem objektiven Verfahren.
    * @key p1/abs4/z14 -/
def zertifizierungssystem (durchDritte oeffentlich allenOffen gemeinsamErarbeitet beiVerstoessen unabhaengigUeberwacht : Wertung) : Wertung :=
  und durchDritte (und oeffentlich (und allenOffen (und gemeinsamErarbeitet (und beiVerstoessen unabhaengigUeberwacht))))

/-- ‚Klimafreundliche Verpackung‘ ist eine allgemeine Umweltaussage. ‚100 % der Energie für diese Verpackung stammen aus erneuerbaren Quellen‘ erklärt sich selbst und ist keine. Ein Siegel, das sich eine Firma selbst ausstellt, hat kein Zertifizierungssystem. -/
theorem uwg_umweltaussage_und_siegel :
    allgemeineUmweltaussage .ja true false .nein = .ja ∧ allgemeineUmweltaussage .ja true false .ja = .nein ∧ allgemeineUmweltaussage .ja true true .nein = .nein ∧ allgemeineUmweltaussage .ja false false .nein = .nein ∧ allgemeineUmweltaussage .nein true false .nein = .nein ∧
    zertifizierungssystem .ja .ja .ja .ja .ja .nein = .nein ∧ zertifizierungssystem .ja .ja .ja .ja .ja .ja = .ja ∧ zertifizierungssystem .nein .ja .ja .ja .ja .ja = .nein ∧ zertifizierungssystem .ja .nein .ja .ja .ja .ja = .nein ∧ zertifizierungssystem .ja .ja .nein .ja .ja .ja = .nein ∧ zertifizierungssystem .ja .ja .ja .nein .ja .ja = .nein ∧ zertifizierungssystem .ja .ja .ja .ja .nein .ja = .nein := by
  decide

/-! ## Übergang für alte Waren (§ 44 Abs 16) -/

/-- § 44 Abs 16 dritter Satz: Können zivilrechtliche Ansprüche wegen der Regeln vom 27. September 2026 bei dieser Ware geltend gemacht werden? `inVerkehr`: Tag, an dem sie in Verkehr gebracht wurde. `klage`: Tag der Geltendmachung. `none`: vor dem 27. September 2026, oder die Ware war am Tag der Klage noch nicht in Verkehr.
    * @key p44/abs16/satz3 -/
def warenansprueche (inVerkehr klage : Datum) : Option Bool :=
  if Datum.lt klage novelle2026 || Datum.lt klage inVerkehr then none
  else some (Datum.lt novelle2026 inVerkehr || Datum.lt ⟨2029, 9, 27⟩ klage)

/-- Ein T-Shirt mit „umweltfreundlich“, das am 27. September 2026 schon im Handel war, kann bis 27. September 2029 bleiben, ohne dass jemand wegen der neuen Regeln klagen kann. Kam es einen Tag später in Verkehr, geht die Klage sofort. -/
theorem uwg_alte_ware :
    warenansprueche ⟨2026, 9, 27⟩ ⟨2026, 11, 3⟩ = some false ∧ warenansprueche ⟨2026, 9, 28⟩ ⟨2026, 11, 3⟩ = some true ∧ warenansprueche ⟨2026, 9, 27⟩ ⟨2029, 9, 27⟩ = some false ∧ warenansprueche ⟨2026, 9, 27⟩ ⟨2029, 9, 28⟩ = some true ∧ warenansprueche ⟨2026, 5, 4⟩ ⟨2026, 9, 26⟩ = none ∧ warenansprueche ⟨2026, 5, 4⟩ ⟨2026, 9, 27⟩ = some false ∧ warenansprueche ⟨2026, 11, 4⟩ ⟨2026, 11, 3⟩ = none ∧ warenansprueche ⟨2026, 11, 3⟩ ⟨2026, 11, 3⟩ = some true := by
  decide

end AustrianLawLean.UWG.Irrefuehrung
