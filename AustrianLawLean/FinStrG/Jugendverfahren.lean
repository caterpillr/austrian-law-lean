import AustrianLawLean.FinStrG.Verhandlung
import AustrianLawLean.JGG.Geltung

/-!
# Verfahren gegen Jugendliche (§§ 180 bis 184 FinStrG)

Fassung: RIS, geltende Fassung am 24. Dezember 2026, CC BY 4.0. § 180 `NOR40271142`, § 181 `NOR40246351`, § 182 `NOR40261208`, § 183 `NOR40246353`, § 184 `NOR40032084`. Früher: § 180 `NOR40246350` (bis 31. August 2025), `NOR40216022` (bis 19. Juli 2022), § 182 `NOR40246352` (bis 17. April 2024), `NOR40216024` (bis 19. Juli 2022).

* **§ 180 Abs 1:** Verfahren wegen einer Jugendstraftat „sind ohne Verzug sowie unter besonderer Berücksichtigung von Alter und Reifegrad des Beschuldigten durchzuführen“; Schule, Kinder- und Jugendhilfe und Jugendgerichtshilfe „sollen“ mithelfen.
* **§ 180 Abs 2:** „Soweit es zur Wahrung der Verteidigungsrechte des Jugendlichen unter Berücksichtigung der Schwere des Finanzvergehens erforderlich ist, ist einem jugendlichen Beschuldigten vor der Vernehmung von Amts wegen ein Verteidiger für das gesamte Verfahren beizugeben, dessen Kosten er nicht zu tragen hat.“ „Dies gilt insbesondere, wenn der gesetzliche Vertreter nicht bekannt, nicht erreichbar oder an der strafbaren Tat beteiligt ist oder der gesetzliche Vertreter außerstande ist (§ 77 Abs. 3), die Kosten der Verteidigung zu tragen.“ Die Beigabe „bleibt aufrecht“, auch wenn er achtzehn wird.
* **§ 180 Abs 3:** Er ist „sobald wie möglich zu informieren“ über den Ausschluss der Öffentlichkeit, den Verteidiger, die Information und die Begleitung durch den gesetzlichen Vertreter oder die Vertrauensperson.
* **§ 181:** „Jugendliche dürfen weder nach § 85 festgenommen noch darf über sie eine Untersuchungshaft nach § 86 verhängt werden“ (`Untersuchungshaft.freiheitsentzugMoeglich`).
* **§ 182 Abs 1:** Ist der gesetzliche Vertreter „nicht bekannt oder nicht erreichbar“ oder wäre seine Verständigung „dem Wohl des Jugendlichen abträglich“ oder könnte sie „das Strafverfahren erheblich gefährden“, kann der Jugendliche „eine andere geeignete Person benennen (Vertrauensperson)“; sonst „hat die Finanzstrafbehörde“ „eine solche zu bestellen“.
* **§ 182 Abs 2:** Die förmliche Vernehmung ist mit Ton und Bild aufzunehmen, „soweit der jugendliche Beschuldigte keinen Verteidiger beizieht oder kein Verteidiger beizugeben ist und auch kein gesetzlicher Vertreter bzw. keine Vertrauensperson anwesend ist“. Nur eine Niederschrift genügt bei einem „unüberwindbaren“ technischen Problem, wenn „angemessene Anstrengungen“ unternommen wurden „und eine Verschiebung der Vernehmung unangemessen wäre“.
* **§ 182 Abs 3:** Einer nicht öffentlichen Verhandlung dürfen auch „die Erziehungsberechtigten, Vertreter der Kinder- und Jugendhilfe und der Jugendgerichtshilfe sowie ein allenfalls bestellter Bewährungshelfer beiwohnen“.
* **§ 182 Abs 4:** Der gesetzliche Vertreter darf „auch gegen den Willen des Beschuldigten zu dessen Gunsten“ Beweise beantragen und „innerhalb der dem Beschuldigten offenstehenden Frist“ Einspruch, Rechtsmittel, Wiedereinsetzung und Wiederaufnahme ergreifen. Ein Verzicht „bedarf der Mitunterfertigung des gesetzlichen Vertreters bzw. der Vertrauensperson oder des gemäß § 180 bestellten Verteidigers“.
* **§ 182 Abs 5:** Dieselben Rechte hat eine andere Person, der „die Pflege und Erziehung“ zukommen, wenn das der Behörde „bekannt“ ist.
* **§ 183:** „Die Finanzstrafbehörde hat dem Pflegschaftsgericht sowie der Kinder- und Jugendhilfe eine Abschrift des Erkenntnisses (der Strafverfügung) zu übersenden“.
* **§ 184:** Für „Personen, die zum Zeitpunkt des Antrittes einer Ersatzfreiheitsstrafe das 18. Lebensjahr noch nicht vollendet haben“, gilt der Jugendstrafvollzug sinngemäß.

## Rechtsprechung

Abfragen am 24. Dezember 2026 nach Norm (VwGH/Justiz/VfGH): §§ 180 bis 184 je 0/0/0. Zum Alter an Geburtstagen siehe `JGG.Geltung` (OGH RS0103987). Das Bundesfinanzgericht ist nicht durchsucht.

**Materialien** (Auslegungshilfe): AB 644 BlgNR XXVI. GP, Zu Z 17 bis 22: Umsetzung der Richtlinie (EU) 2016/800; „Außerstande“ ist der Vertreter, wenn der ‚zu einer einfachen Lebensführung notwendige Unterhalt beeinträchtigt wäre‘. ErläutRV 1534 BlgNR XXVII. GP, Zu Z 17 und 23: Für das Alter ist ‚auf den Zeitpunkt der Tatbegehung abzustellen‘. Zu Z 21 und 24: Die Vertrauensperson ist auch dann zu bestellen, wenn ein Verteidiger beizugeben ist. Zu Z 22: Aufzunehmen ist, ‚wenn die Vernehmung in Abwesenheit des gesetzlichen Vertreters bzw. der Vertrauensperson oder ohne Beiziehung bzw. Beigabe eines (Verfahrenshilfe-)Verteidigers erfolgt‘; bei nicht notwendiger Verteidigung erscheine ‚eine generelle Pflicht zur Aufzeichnung der Vernehmung in Ton und Bild als überschießend‘. Zu Z 25: Die Kinder- und Jugendhilfe soll ‚auch in jenen Fällen‘ eine Mitteilung erhalten, ‚in denen der Jugendliche nicht bestraft wurde‘.

## Befunde

* **Wortlaut und Materialien widersprechen einander bei der Aufnahme der Vernehmung** (`aufnahme_widerspruch`): Das Gesetz verlangt sie, soweit der Jugendliche „keinen Verteidiger beizieht oder kein Verteidiger beizugeben ist und auch kein gesetzlicher Vertreter bzw. keine Vertrauensperson anwesend ist“. Danach entfällt sie, wenn der Vertreter dabei ist; nach den Erläuterungen reicht das nicht, wenn der Verteidiger fehlt.
* **Ein Verzicht des Jugendlichen allein ist wirkungslos** (`verzicht_nie_allein`); die Unterschrift eines selbst gewählten Verteidigers nennt das Gesetz nicht, nur die des nach § 180 bestellten.
* **Anders als ein Erwachsener bekommt ein Jugendlicher den Verteidiger ohne Antrag** und nicht nur vor dem Spruchsenat (vergleiche `Verteidigung.verteidigerBeizugeben`).

## Auslegung

* **Verteidiger, wenn der Vertreter fehlt, beteiligt oder mittellos ist:** Lesart 1: „Dies gilt insbesondere“ macht diese Fälle zu solchen, in denen er immer erforderlich ist. Lesart 2: Auch dann nur, soweit es zur Wahrung der Verteidigungsrechte „erforderlich ist“. Ist er nach der Schwere des Vergehens nicht erforderlich, ist das Ergebnis `offen`.
* **Aufnahme der Vernehmung:** Lesart 1 (Wortlaut): Pflicht nur, wenn weder ein Verteidiger noch ein Vertreter dabei ist. Lesart 2 (Materialien): Pflicht, sobald einer von beiden fehlt. `offen`, wenn genau einer dabei ist. Der Satzbau ist auch in sich unklar: Streng gelesen reicht für den ersten Teil schon, dass kein Verteidiger „beizugeben ist“, auch wenn der Jugendliche selbst einen beizieht. Art 9 der Richtlinie (EU) 2016/800 verlangt die Aufnahme, wenn sie nach den Umständen verhältnismäßig ist, und entscheidet den Streit nicht.
* **Wer jugendlich ist:** § 180 Abs 1 stellt für die Eile auf die Tat ab, die übrigen Absätze sagen jugendlicher Beschuldigter. Die Funktionen setzen voraus, dass er als Jugendlicher zu behandeln ist; nach den Materialien zählt die Tatzeit. Gegenlesart: das Alter bei der Verfahrenshandlung, wofür spricht, dass Abs 2 letzter Satz das Achtzehnwerden eigens regelt.
* **Erziehungsberechtigte, die nicht gesetzliche Vertreter sind:** Abs 3 lässt sie bei der Verhandlung zu; Beweisanträge und Rechtsmittel hat nur, wem die Pflege und Erziehung im Sinn des Abs 5 zukommt. Ob das dieselben Personen sind, sagt das Gesetz nicht: `offen`.
* **Vertrauensperson, die der Jugendliche nennt, die aber nicht geeignet ist:** Die Behörde bestellt eine andere, als wäre keine benannt.

## Zeitlicher Bereich

* **Vertrauensperson:** Bis 19. Juli 2022 war keine zu bestellen, wenn „von Amts wegen ein Verteidiger beizugeben“ war (`NOR40216024`); seither gibt es die Ausnahme nicht mehr. Für den Verzicht nannte Abs 4 damals nur den gesetzlichen Vertreter und den bestellten Verteidiger; die Vertrauensperson hatte aber schon nach Abs 1 „die Rechte des gesetzlichen Vertreters“.
* **Pflegeperson (Abs 5):** Bis 17. April 2024 musste ihr die Pflege und Erziehung „vom Pflegschaftsgericht“ „übertragen“ sein (`NOR40246352`); seither genügt, dass sie ihr zukommt.
* Der Verteidiger nach Abs 2 und die Vertrauensperson seit 23. Juli 2019; davor konnte nach § 180 Abs 2 auch ein Beamter zum Verteidiger bestellt werden (`NOR40144953`). Dass die Beigabe für das ganze Verfahren gilt und aufrecht bleibt, steht erst seit 20. Juli 2022 im Gesetz; für die Zeit davor ist es `offen`. Die Liste der Informationen und die Mitteilung an die Kinder- und Jugendhilfe ebenfalls seit 20. Juli 2022. Zwischen 2019 und 2022 war die Vernehmung immer aufzunehmen.
* Die Funktionen zum Beistand, zur Vernehmung und zur Vertretung sind vor dem 23. Juli 2019 `none`. `verzichtMitunterfertigt` hat keinen Tag als Eingabe und gilt für Verzichte seit 23. Juli 2019.
* § 184 gilt seit 26. Juni 2002 für unter 18-Jährige (davor `NOR12049673`).

## Nicht modelliert

* Die Mithilfe von Schule und Jugendgerichtshilfe und das Gebot der Eile (§ 180 Abs 1), die Information des Jugendlichen über seine Rechte (§ 180 Abs 3), die Verständigung des gesetzlichen Vertreters (§ 182 Abs 1 Satz 1): Pflichten ohne eigene Rechtsfolge im Gesetz; Umstände für Maßnahmen des Pflegschaftsgerichts (§ 183), der Jugendstrafvollzug (`JGG.Vollzug`).
* Strafmündigkeit und verzögerte Reife (§ 7 Abs 2 und 3, siehe `Schuld`), Strafrahmen für Jugendliche (§ 24), Kosten (§ 185 Abs 7).
* Ob ein Verteidiger erforderlich, eine Person geeignet oder eine Gefahr gegeben ist (Eingaben).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 180 bis 184 FinStrG (Verteidiger von Amts wegen, Vertrauensperson, Aufnahme der Vernehmung, Rechte des gesetzlichen Vertreters, Verzicht, Jugendstrafvollzug) | `aufnahme_widerspruch`, `verzicht_nie_allein`, `jugendverteidiger_beispiele`

namespace AustrianLawLean.FinStrG.Jugendverfahren

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open Geltung (seit)

/-! ## Verteidiger von Amts wegen (§ 180 Abs 2) -/

/-- Lage des gesetzlichen Vertreters und des Falls. -/
structure Lage where
  /-- Ein Verteidiger ist nach der Schwere des Finanzvergehens zur Wahrung der Verteidigungsrechte erforderlich. -/
  erforderlich : Wertung
  vertreterUnbekannt : Bool
  vertreterUnerreichbar : Bool
  /-- Der gesetzliche Vertreter ist an der Tat beteiligt. -/
  vertreterBeteiligt : Bool
  /-- Er kann die Kosten der Verteidigung nicht tragen, ohne den notwendigen Unterhalt zu beeinträchtigen. -/
  vertreterAusserstande : Wertung
  /-- Ein Verteidiger wurde in diesem Verfahren schon beigegeben. -/
  schonBeigegeben : Bool
  deriving DecidableEq, Repr

/-- § 180 Abs 2 Satz 2: Liegt einer der Fälle vor, in denen Satz 1 „insbesondere“ gilt? -/
def hervorgehobenerFall (l : Lage) : Wertung := Wertung.oder (Wertung.ofBool (l.vertreterUnbekannt || l.vertreterUnerreichbar || l.vertreterBeteiligt)) l.vertreterAusserstande

/-- § 180 Abs 2: Hat die Behörde einen Verteidiger beizugeben oder bleibt er beigegeben? `none`: vor dem 23. Juli 2019. -/
def verteidigerVonAmtsWegen (tag : Datum) (l : Lage) : Option Wertung :=
  if !seit .umsatzsteuerbetrug2019 tag then none
  else if l.schonBeigegeben && seit .aufnahme2022 tag then some .ja
  else some (match l.erforderlich, hervorgehobenerFall l with
    | .ja, _ => .ja
    | .nein, .nein => if l.schonBeigegeben then .offen else .nein
    | _, _ => .offen)

/-- Musterfall: Verteidiger nicht erforderlich, Eltern bekannt, erreichbar und zahlungsfähig. -/
def musterLage : Lage := ⟨.nein, false, false, false, .nein, false⟩

/-- Beispiele zu jedem Fall und den Grenztagen. -/
theorem jugendverteidiger_beispiele :
    let t : Datum := ⟨2026, 12, 24⟩
    let l := musterLage
    let v := verteidigerVonAmtsWegen
    v t l = some .nein ∧ v t { l with erforderlich := .ja } = some .ja ∧ v t { l with vertreterUnbekannt := true } = some .offen ∧ v t { l with vertreterUnerreichbar := true } = some .offen ∧ v t { l with vertreterBeteiligt := true } = some .offen ∧ v t { l with vertreterAusserstande := .ja } = some .offen ∧
    v t { l with erforderlich := .ja, vertreterBeteiligt := true } = some .ja ∧ v t { l with erforderlich := .offen } = some .offen ∧ v t { l with schonBeigegeben := true } = some .ja ∧ v ⟨2022, 7, 19⟩ { l with schonBeigegeben := true } = some .offen ∧ v ⟨2022, 7, 19⟩ l = some .nein ∧ v ⟨2022, 7, 20⟩ { l with schonBeigegeben := true } = some .ja ∧
    v ⟨2019, 7, 23⟩ { l with erforderlich := .ja } = some .ja ∧ v ⟨2019, 7, 22⟩ { l with erforderlich := .ja } = none := by
  decide

/-! ## Gesetzlicher Vertreter und Vertrauensperson (§ 182 Abs 1) -/

/-- Wer die Rechte des gesetzlichen Vertreters ausübt. -/
inductive Beistand where
  | gesetzlicherVertreter
  /-- Die vom Jugendlichen benannte Vertrauensperson. -/
  | benannte
  /-- Eine von der Finanzstrafbehörde bestellte Vertrauensperson. -/
  | bestellte
  /-- Bis 19. Juli 2022: Es ist keine zu bestellen, weil ein Verteidiger von Amts wegen beizugeben ist. -/
  | keiner
  | offen
  deriving DecidableEq, Repr

/-- § 182 Abs 1 Satz 2 bis 4. `verteidigerBeizugeben`: Von Amts wegen ist ein Verteidiger beizugeben (§ 180 Abs 2; nur bis 19. Juli 2022 von Bedeutung). `abtraeglich`: Die Verständigung wäre dem Wohl des Jugendlichen abträglich; `gefaehrdend`: Sie könnte das Verfahren erheblich gefährden; `benannt`: Ist die vom Jugendlichen benannte Person geeignet? `none` dort: keine benannt; `none` als Ergebnis: vor dem 23. Juli 2019. -/
def beistand (tag : Datum) (verteidigerBeizugeben : Wertung) (unbekanntOderUnerreichbar : Bool) (abtraeglich gefaehrdend : Wertung) (benannt : Option Wertung) : Option Beistand :=
  if !seit .umsatzsteuerbetrug2019 tag then none
  else some <| match Wertung.oder (Wertung.ofBool unbekanntOderUnerreichbar) (Wertung.oder abtraeglich gefaehrdend) with
  | .nein => .gesetzlicherVertreter
  | .offen => .offen
  | .ja => match benannt with
    | some .ja => .benannte
    | some .offen => .offen
    | _ => if seit .aufnahme2022 tag then .bestellte else match verteidigerBeizugeben with
      | .ja => .keiner
      | .nein => .bestellte
      | .offen => .offen

/-- Beispiele zu jedem Fall und den Grenztagen. -/
theorem beistand_beispiele :
    let b := beistand ⟨2026, 12, 24⟩ .ja
    b false .nein .nein (some .ja) = some .gesetzlicherVertreter ∧ b true .nein .nein (some .ja) = some .benannte ∧ b false .ja .nein (some .ja) = some .benannte ∧ b false .nein .ja none = some .bestellte ∧ b true .nein .nein (some .nein) = some .bestellte ∧
    b true .nein .nein (some .offen) = some .offen ∧ b false .offen .nein none = some .offen ∧ beistand ⟨2022, 7, 20⟩ .ja true .nein .nein none = some .bestellte ∧ beistand ⟨2022, 7, 19⟩ .ja true .nein .nein none = some .keiner ∧ beistand ⟨2022, 7, 19⟩ .nein true .nein .nein none = some .bestellte ∧
    beistand ⟨2022, 7, 19⟩ .offen true .nein .nein none = some .offen ∧ beistand ⟨2022, 7, 19⟩ .ja true .nein .nein (some .ja) = some .benannte ∧ beistand ⟨2019, 7, 23⟩ .ja true .nein .nein none = some .keiner ∧ beistand ⟨2019, 7, 22⟩ .nein true .nein .nein none = none := by
  decide

/-! ## Aufnahme der Vernehmung (§ 182 Abs 2) -/

/-- Wie die förmliche Vernehmung festzuhalten ist. -/
inductive Dokumentation where
  /-- Ton- und Bildaufnahme (§ 56a). -/
  | aufnahme
  /-- Eine Niederschrift genügt. -/
  | niederschrift
  | offen
  deriving DecidableEq, Repr

/-- Lesart nach dem Wortlaut: aufzunehmen, wenn weder Verteidiger noch Vertreter dabei ist. -/
def pflichtNachWortlaut (verteidiger vertreter : Bool) : Bool := !verteidiger && !vertreter

/-- Lesart nach den Materialien: aufzunehmen, wenn einer von beiden fehlt. -/
def pflichtNachMaterialien (verteidiger vertreter : Bool) : Bool := !verteidiger || !vertreter

/-- § 182 Abs 2 Satz 2 und 3. `verteidiger`: Er hat einen beigezogen, oder ihm ist einer beizugeben; `vertreter`: Gesetzlicher Vertreter oder Vertrauensperson ist anwesend; `technischUnmoeglich`: unüberwindbares technisches Problem; `bemueht`: angemessene Anstrengungen zur Behebung; `verschiebungUnangemessen`: Eine Verschiebung wäre unangemessen. `none`: vor dem 23. Juli 2019. -/
def dokumentation (tag : Datum) (verteidiger vertreter : Bool) (technischUnmoeglich bemueht verschiebungUnangemessen : Wertung) : Option Dokumentation :=
  if !seit .umsatzsteuerbetrug2019 tag then none
  else if !seit .aufnahme2022 tag then some .aufnahme
  else if !pflichtNachMaterialien verteidiger vertreter then some .niederschrift
  else match Wertung.und technischUnmoeglich (Wertung.und bemueht verschiebungUnangemessen) with
    | .ja => some .niederschrift
    | .offen => some .offen
    | .nein => some (if pflichtNachWortlaut verteidiger vertreter then .aufnahme else .offen)

/-- Beispiele zu jeder Voraussetzung und den Grenztagen. -/
theorem jugendvernehmung_beispiele :
    let t : Datum := ⟨2026, 12, 24⟩
    let d := fun a b => dokumentation t a b .nein .nein .nein
    d false false = some .aufnahme ∧ d true true = some .niederschrift ∧ d true false = some .offen ∧ d false true = some .offen ∧ dokumentation t false false .ja .ja .ja = some .niederschrift ∧ dokumentation t false false .ja .nein .ja = some .aufnahme ∧ dokumentation t false false .ja .ja .nein = some .aufnahme ∧
    dokumentation t false false .nein .ja .ja = some .aufnahme ∧ dokumentation t false false .ja .ja .offen = some .offen ∧ dokumentation ⟨2022, 7, 19⟩ true true .ja .ja .ja = some .aufnahme ∧ dokumentation ⟨2022, 7, 20⟩ true true .nein .nein .nein = some .niederschrift ∧
    dokumentation ⟨2019, 7, 23⟩ true true .nein .nein .nein = some .aufnahme ∧ dokumentation ⟨2019, 7, 22⟩ false false .nein .nein .nein = none := by
  decide

/-- **Befund:** Wortlaut und Materialien kommen genau dann zu verschiedenen Ergebnissen, wenn nur einer von beiden (Verteidiger oder Vertreter) dabei ist. -/
theorem aufnahme_widerspruch (verteidiger vertreter : Bool) : pflichtNachWortlaut verteidiger vertreter ≠ pflichtNachMaterialien verteidiger vertreter ↔ verteidiger ≠ vertreter := by
  cases verteidiger <;> cases vertreter <;> decide

/-! ## Rechte des gesetzlichen Vertreters (§ 182 Abs 3 bis 5) -/

/-- Personen um den Jugendlichen. -/
inductive Person where
  | gesetzlicherVertreter
  | vertrauensperson
  /-- Eine andere Person, der Pflege und Erziehung zukommen. `bekannt`: Die Behörde weiß davon; `vomGericht`: Das Pflegschaftsgericht hat sie ihr übertragen. -/
  | pflegeperson (bekannt vomGericht : Bool)
  | erziehungsberechtigter
  | kinderUndJugendhilfe
  | jugendgerichtshilfe
  | bewaehrungshelfer
  | andere
  deriving DecidableEq, Repr

/-- § 182 Abs 5: Hat die Pflegeperson die Rechte des gesetzlichen Vertreters? Bis 17. April 2024 nur nach einer Übertragung durch das Pflegschaftsgericht. -/
def pflegepersonBerechtigt (tag : Datum) (bekannt vomGericht : Bool) : Bool := bekannt && (vomGericht || seit .verteidiger2024 tag)

/-- § 182 Abs 1, 4 und 5: Darf die Person ohne Vollmacht zugunsten des Jugendlichen, auch gegen seinen Willen, Beweise beantragen, Einspruch und Rechtsmittel erheben, Wiedereinsetzung und Wiederaufnahme beantragen? Die Vertrauensperson, solange sie an die Stelle des gesetzlichen Vertreters tritt. `none`: vor dem 23. Juli 2019. -/
def darfFuerJugendlichenHandeln (tag : Datum) (p : Person) : Option Wertung :=
  if !seit .umsatzsteuerbetrug2019 tag then none
  else some <| match p with
    | .gesetzlicherVertreter | .vertrauensperson => .ja
    | .pflegeperson bekannt vomGericht => Wertung.ofBool (pflegepersonBerechtigt tag bekannt vomGericht)
    | .erziehungsberechtigter => .offen
    | _ => .nein

/-- § 182 Abs 3 und 5: Darf die Person bei einer nicht öffentlichen Verhandlung dabei sein? `offen` für andere: Sie nennt Abs 3 nicht; für sie gilt § 127 (`Verhandlung`). `none`: vor dem 23. Juli 2019. -/
def darfBeiwohnen (tag : Datum) (p : Person) : Option Wertung :=
  if !seit .umsatzsteuerbetrug2019 tag then none
  else some <| match p with
    | .andere => .offen
    | .pflegeperson bekannt vomGericht => if pflegepersonBerechtigt tag bekannt vomGericht then .ja else .offen
    | _ => .ja

/-- § 182 Abs 4: Kommt das Rechtsmittel des Vertreters rechtzeitig? Es zählt die Frist des Jugendlichen. -/
def vertreterRechtzeitig (p : Person) (fristDesJugendlichen eingebracht : Datum) : Option Wertung := (darfFuerJugendlichenHandeln eingebracht p).map fun w => Wertung.und w (Wertung.ofBool (Datum.le eingebracht fristDesJugendlichen))

/-- Beispiele zu jeder Person und den Grenztagen. -/
theorem jugendvertretung_beispiele :
    let t : Datum := ⟨2026, 12, 24⟩
    let d := darfFuerJugendlichenHandeln
    let alt : Datum := ⟨2024, 4, 17⟩
    d t .gesetzlicherVertreter = some .ja ∧ d t .vertrauensperson = some .ja ∧ d t (.pflegeperson true false) = some .ja ∧ d t (.pflegeperson false true) = some .nein ∧ d t .bewaehrungshelfer = some .nein ∧ d t .erziehungsberechtigter = some .offen ∧
    d ⟨2024, 4, 18⟩ (.pflegeperson true false) = some .ja ∧ d alt (.pflegeperson true false) = some .nein ∧ d alt (.pflegeperson true true) = some .ja ∧ d ⟨2019, 7, 23⟩ .gesetzlicherVertreter = some .ja ∧ d ⟨2019, 7, 22⟩ .gesetzlicherVertreter = none ∧
    ([.gesetzlicherVertreter, .vertrauensperson, .pflegeperson true false, .erziehungsberechtigter, .kinderUndJugendhilfe, .jugendgerichtshilfe, .bewaehrungshelfer] : List Person).map (darfBeiwohnen t) = List.replicate 7 (some .ja) ∧ darfBeiwohnen t .andere = some .offen ∧ darfBeiwohnen t (.pflegeperson false true) = some .offen ∧
    darfBeiwohnen alt (.pflegeperson true false) = some .offen ∧ darfBeiwohnen alt (.pflegeperson true true) = some .ja ∧ darfBeiwohnen ⟨2019, 7, 23⟩ .vertrauensperson = some .ja ∧ darfBeiwohnen ⟨2019, 7, 22⟩ .vertrauensperson = none ∧
    vertreterRechtzeitig .gesetzlicherVertreter ⟨2026, 12, 30⟩ ⟨2026, 12, 30⟩ = some .ja ∧ vertreterRechtzeitig .gesetzlicherVertreter ⟨2026, 12, 30⟩ ⟨2026, 12, 31⟩ = some .nein ∧ vertreterRechtzeitig .bewaehrungshelfer ⟨2026, 12, 30⟩ ⟨2026, 12, 30⟩ = some .nein := by
  decide

/-- Unterschriften unter einem Verzicht des Jugendlichen auf Rechtsmittel oder Einspruch. -/
structure Verzichtsunterschriften where
  /-- Gesetzlicher Vertreter, Vertrauensperson oder eine Person nach Abs 5. -/
  vertreterOderVertrauensperson : Bool
  /-- Der nach § 180 Abs 2 beigegebene Verteidiger. -/
  bestellterVerteidiger : Bool
  /-- Ein selbst gewählter Verteidiger. -/
  gewaehlterVerteidiger : Bool
  deriving DecidableEq, Repr

/-- § 182 Abs 4 Satz 2: Ist der Verzicht mitunterfertigt, wie es das Gesetz verlangt? Der gewählte Verteidiger ist nicht genannt. -/
def verzichtMitunterfertigt (u : Verzichtsunterschriften) : Bool := u.vertreterOderVertrauensperson || u.bestellterVerteidiger

/-- **Befund:** Der Jugendliche allein kann nicht verzichten; auch die Unterschrift eines selbst gewählten Verteidigers genügt nach dem Wortlaut nicht. -/
theorem verzicht_nie_allein (g : Bool) :
    verzichtMitunterfertigt ⟨false, false, g⟩ = false ∧ verzichtMitunterfertigt ⟨true, false, g⟩ = true ∧ verzichtMitunterfertigt ⟨false, true, g⟩ = true := by
  cases g <;> decide

/-! ## Mitteilungen und Vollzug (§§ 183, 184) -/

/-- Stellen, die von der Entscheidung zu verständigen sind. -/
inductive Stelle where
  | pflegschaftsgericht
  | kinderUndJugendhilfe
  deriving DecidableEq, Repr

/-- § 183: Wer bekommt eine Abschrift des Erkenntnisses oder der Strafverfügung? -/
def abschriftAn (tag : Datum) : List Stelle := if seit .aufnahme2022 tag then [.pflegschaftsgericht, .kinderUndJugendhilfe] else [.pflegschaftsgericht]

/-- § 184: Gilt beim Antritt einer Ersatzfreiheitsstrafe der Jugendstrafvollzug? Der 18. Geburtstag zählt noch dazu (`JGG.Geltung.alterJGG`). `none`: vor dem 26. Juni 2002. -/
def jugendstrafvollzug (geburt antritt : Datum) : Option Bool :=
  if seit .unter18 antritt then some (decide (JGG.Geltung.alterJGG geburt antritt < 18)) else none

/-- Grenztage. -/
theorem jugendstrafvollzug_beispiele :
    abschriftAn ⟨2022, 7, 19⟩ = [.pflegschaftsgericht] ∧ abschriftAn ⟨2022, 7, 20⟩ = [.pflegschaftsgericht, .kinderUndJugendhilfe] ∧ jugendstrafvollzug ⟨2008, 12, 23⟩ ⟨2026, 12, 23⟩ = some true ∧ jugendstrafvollzug ⟨2008, 12, 23⟩ ⟨2026, 12, 24⟩ = some false ∧
    jugendstrafvollzug ⟨1985, 1, 1⟩ ⟨2002, 6, 26⟩ = some true ∧ jugendstrafvollzug ⟨1985, 1, 1⟩ ⟨2002, 6, 25⟩ = none := by
  decide

end AustrianLawLean.FinStrG.Jugendverfahren
