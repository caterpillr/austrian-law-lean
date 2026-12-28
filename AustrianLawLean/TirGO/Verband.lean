import AustrianLawLean.GemeindeOrdnung.Sitzungsfristen
import AustrianLawLean.GemeindeOrdnung.Beschluss
import AustrianLawLean.Grundlagen.GrundverkehrFrist

/-!
# Tiroler Gemeindeordnung 2001: Gemeindeverbände

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Tirol, Tiroler Gemeindeordnung 2001, Gesetzesnummer 20000101, Fassung vom 28. Dezember 2026, CC BY 4.0:
§ 129 (`LTI40046614`), § 133 (`LTI40050189`), § 134 (`LTI40017094`), § 135 (`LTI40056186`, seit 14. November 2026; davor `LTI40049782`), § 136 (`LTI40017096`),
§ 137 (`LTI40017098`), § 138 (`LTI40017099`), § 141 (`LTI40042550`, seit 12. Juli 2019), § 142 (`LTI40033553`).

Zitate:
* **§ 129 Abs 1:** „wenn dies a) bei einem Gemeindeverband, der Angelegenheiten der Hoheitsverwaltung besorgen soll, die Funktion der beteiligten
  Gemeinden als Selbstverwaltungskörper nicht gefährdet und b) bei einem Gemeindeverband, der Angelegenheiten der Gemeinden als Träger von
  Privatrechten besorgen soll, aus Gründen der Sparsamkeit, Wirtschaftlichkeit oder Zweckmäßigkeit im Interesse der beteiligten Gemeinden liegt.“
* **§ 129 Abs 3:** „bedürfen übereinstimmender Beschlüsse der Gemeinderäte aller beteiligten Gemeinden.“ und „bedürfen weiters der Genehmigung
  der Landesregierung.“
* **§ 129 Abs 5:** „so kann die Landesregierung auf Antrag der betreffenden Gemeinde durch Verordnung die Vereinbarung ändern, wenn a) der
  Gemeinde die Zugehörigkeit zum Gemeindeverband wirtschaftlich nicht mehr zumutbar ist, b) der Gemeindeverband durch das Ausscheiden der
  Gemeinde in seinem Bestand nicht gefährdet wird und c) die jeweilige Voraussetzung nach Abs. 1 weiterhin vorliegt.“
* **§ 134 Abs 1:** „Für Gemeindeverbände mit mehr als sieben Gemeinden kann überdies ein Verbandsausschuss gebildet werden, wenn dies der
  Entlastung der Verbandsversammlung dient. Für Gemeindeverbände mit mehr als zwölf Gemeinden ist ein Verbandsausschuss zu bilden.“
* **§ 133 Abs 1 lit d:** „die hiefür erforderlichen Bestimmungen, wenn für die Beschlussfassung strengere Voraussetzungen als nach den §§ 135 Abs. 3 und
  136 Abs. 2 festgelegt werden sollen“.
* **§ 135 Abs 1:** „Sofern in der Satzung nichts anderes bestimmt ist, haben Gemeinden, deren Anteil an der Mittelaufbringung des der
  Neuzusammensetzung der Verbandsversammlung vorangegangenen Finanzjahres des Gemeindeverbandes mehr als 20 v. H. beträgt, weitere Vertreter in
  die Verbandsversammlung zu entsenden, höchstens jedoch einen für je weitere angefangene 10 v. H.“
* **§ 135 Abs 3:** „ist die Verbandsversammlung beschlussfähig, wenn alle Mitglieder ordnungsgemäß eingeladen wurden und der Verbandsobmann oder sein
  Stellvertreter und insgesamt mehr als die Hälfte der Mitglieder anwesend sind.“; „Wird diese Anzahl nicht erreicht, so ist innerhalb von zwei
  Wochen eine weitere Sitzung einzuberufen, die ohne Rücksicht auf die Anzahl der anwesenden Mitglieder beschlussfähig ist.“; „die Mehrheit
  der Stimmen der anwesenden Mitglieder erforderlich.“
* **§ 135 Abs 5:** „Erfolgt keine Stimmabgabe binnen offener Frist, so gilt dies als Ablehnung.“
* **§ 136 Abs 2:** „und so viele weitere Mitglieder anwesend sind, dass die Anzahl der stimmberechtigten Mitglieder mindestens drei beträgt.“
* **§ 137 Abs 2:** „Der Verbandsobmann und sein Stellvertreter haben, wenn sie nicht Vertreter einer dem Gemeindeverband angehörenden Gemeinde
  sind, in der Verbandsversammlung und im Verbandsausschuss nur beratende Stimme.“
* **§ 138:** „Er besteht aus der in der Satzung festgesetzten Anzahl, mindestens aber aus drei Mitgliedern.“
* **§ 141 Abs 2:** „Dritten gegenüber haften die einem Gemeindeverband angehörenden Gemeinden für dessen Verbindlichkeiten zur ungeteilten
  Hand.“
* **§ 141 Abs 3:** „Der Verbandsobmann hat den Gemeinden bis spätestens 31. Oktober die im folgenden Jahr zu entrichtenden Vorauszahlungen“
  mitzuteilen; „Die Gemeinden können innerhalb von sechs Wochen nach der Zustellung der Mitteilung des Verbandsobmannes bei der Landesregierung
  die Festsetzung“ beantragen. „Wird ein solcher Antrag nicht gestellt, so gilt die Mitteilung des Verbandsobmannes als Rückstandsausweis.“
* **§ 141 Abs 4:** „Das verbleibende Vermögen ist, soweit in der Satzung nichts anderes bestimmt ist, auf die beteiligten Gemeinden in dem
  Verhältnis aufzuteilen, in dem sie zur Bildung des Vermögens des Gemeindeverbandes beigetragen haben.“
* **§ 142 Abs 2:** „unterliegen nur hinsichtlich der Einhaltung der organisationsrechtlichen Bestimmungen (§§ 133 bis 141) sowie der
  Bestimmungen ihrer Satzung der Aufsicht des Landes.“

## Geltungsbeginn

§§ 134 und 136 bis 138 gelten in der heutigen Fassung seit 1. Juli 2001. § 129 ist ab 20. November 2021 modelliert (seit dann mit Abs 8; die
Abs 1 bis 5 stimmen mit der früheren Fassung überein), § 141 ab 12. Juli 2019 (davor andere Zählung und Vorauszahlungen bis 30. statt 31. Oktober), § 142 ab 22. Februar 2012. § 135 Abs 1 hängt am Tag: seit 14. November 2026 (`LTI40056186`) mit dem Vorbehalt der Satzung;
am 30. Juni 2025 und am 13. November 2026 (`LTI40049782`, `LTI40049783`) ohne ihn, mit derselben Höchstzahl. Vor dem 30. Juni 2025 `none`
(die Vorgeschichte ist nicht vollständig gelesen). Beschlussfähigkeit und Umlaufbeschluss der Verbandsversammlung (§ 135 Abs 3 und 5) antworten
ebenfalls erst ab 30. Juni 2025 (am 19. November 2021, `LTI40042549`, gab es den Umlaufweg noch nicht).

## Rechtsprechung

Abgefragt am 28. Dezember 2026 in den Rechtssätzen (VwGH, VfGH, LVwG) zu ‚GdO Tir 2001‘ §§ 129, 134 bis 138, 141 und 142: zu §§ 129 bis 138 kein
Treffer (LVwG zu § 141: ein Treffer ohne Rechtssatzwortlaut zu diesem Modul). VwGH 13. 10. 2015, Ra 2015/01/0184,
ECLI:AT:VWGH:2015:RA2015010184.L03 (zu § 142) betrifft die
Parteistellung im Aufsichtsverfahren, die nicht modelliert ist. Die Entscheidungstexte wurden nicht durchsucht; ein Erkenntnis zu einer Verbandsumlage
(LVwG-2018/23/0748-11, Abwasserverband) betrifft die frühere Fassung und ist nicht ausgewertet.

## Lesarten

* **§ 134 Abs 1.** Bei höchstens sieben Gemeinden gibt es keinen Verbandsausschuss: Das Gesetz nennt als Organe nur Versammlung und Obmann und
  erlaubt den Ausschuss erst darüber.
* **§ 135 Abs 1.** Die Höchstzahl ist je Gemeinde die Zahl der angefangenen 10 Prozentpunkte über 20; bei genau 20 % keine. Eine Mindestzahl
  über der Höchstzahl null ergibt der Text nicht.
* **§ 135 Abs 1.** Das Gesetz sagt ‚haben … zu entsenden‘ und im nächsten Satz (Neugründung) ‚Recht zur Entsendung‘; modelliert ist nur die
  Höchstzahl. Bei Neugründung richtet sich der Anteil nach der Satzung, sonst nach dem vorangegangenen Finanzjahr (Eingabe `anteilBp`).
* **§ 135 Abs 3, weitere Sitzung.** Erlassen ist nur die Zahl der Anwesenden. Ob es weiter auf Obmann oder Stellvertreter ankommt, sagt der Text
  nicht: ohne sie oder ganz ohne Anwesende `offen`.
* **§ 135 Abs 3, § 136 Abs 2, Satzung.** Für die Beschlussfähigkeit darf die Satzung ‚anderes‘ bestimmen (dann `offen`), für die Mehrheit nur
  Strengeres (dann ist nur die Ablehnung sicher). Ob beratende Mitglieder (§ 136a, externer Obmann) zur Mitgliederzahl der Versammlung zählen,
  ist nicht entschieden; die Zahl ist Eingabe.
* **§ 135 Abs 5.** Ohne Dringlichkeit kommt im Umlaufweg kein Beschluss zustande. Im Umlaufweg zählt die nicht abgegebene Stimme als Nein; angenommen ist der Antrag mit der Mehrheit aller Mitglieder, die
  Stimmen haben.
* **§ 141 Abs 3, Frühjahr 2020.** Zwei Wege: Das COVID-19-Verwaltungsrechtliche Begleitgesetz (§ 2 Abs 1 Z 1) nimmt für verfahrenseinleitende
  Anträge die Zeit vom 22. März bis 30. April 2020 aus; § 323c Abs 1 BAO unterbricht dagegen nur Fristen des ordentlichen Rechtsmittelverfahrens,
  also nicht diesen Antrag. Welches Verfahrensrecht für die Verbandsbeiträge gilt, ist nicht entschieden: Berührt die Sechswochenfrist den Zeitraum,
  ist ein sonst verspäteter Antrag bis zum verlängerten Ende `offen`, ebenso der Rückstandsausweis (`Grundlagen.GrundverkehrFrist`).
* **§ 141 Abs 4.** Das Aufteilen nach Verhältnis der Beiträge wird abgerundet in Cent; ein Rest bleibt unverteilt (das Gesetz regelt die Rundung
  nicht).

## Befunde

* **Die Aufteilung nach Beitragsverhältnis verteilt nie mehr, als nach Deckung der Schulden bleibt (`TirGO.Verband.aufteilung_nie_mehr`).**

## Nicht modelliert

* § 132: Für die durch Landesgesetz gebildeten Gemeindeverbände gilt die Gemeindeordnung nur, soweit das Gesetz, das sie bildet, nichts
  Abweichendes enthält. Alle Funktionen hier setzen voraus, dass keine solche Abweichung besteht (vereinbarter Verband).
* § 129 Abs 2 (Mindestinhalt), Abs 4, 6 bis 8; §§ 130 und 131 (Verbände durch Verordnung); § 133 (Satzung), außer dem Vorbehalt strengerer Beschlussregeln.
* § 129 Abs 3: Die Auflösung braucht die Beschlüsse, aber keine Genehmigung (nur Anzeige, Abs 6). Postlauf (§ 33 Abs 3 AVG) beim Antrag nach
  § 141 Abs 3.
* § 135 Abs 2, 4 und 6 (Vertretung, Videokonferenz, Kundmachung); § 136a (Vertreter der Bediensteten); § 137 Abs 1 und 3; §§ 139, 140, 140a.
* § 141 Abs 1, 3 Satz 3 und 5, Abs 5 und 6; § 142 Abs 3; § 142a (Verwaltungsgemeinschaften).
-/

-- Modultabelle: §§ 129, 134, 135, 136, 137, 138, 141 Abs 2 bis 4 und 142 TirGO 2001 | `aufteilung_nie_mehr`, `ausschuss_ab_dreizehn`, `hoechstens_monoton`

namespace AustrianLawLean.TirGO.Verband

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.GemeindeOrdnung.Sitzungsfristen
open AustrianLawLean.GemeindeOrdnung.Beschluss

/-- Inkrafttreten der Gemeindeordnung. -/
def beginnGO : Datum := ⟨2001, 7, 1⟩

/-- Beginn der modellierten Fassung des § 129. -/
def beginn129 : Datum := ⟨2021, 11, 20⟩

/-- Beginn der modellierten Fassung des § 141. -/
def beginn141 : Datum := ⟨2019, 7, 12⟩

/-- Beginn der modellierten Fassung des § 142. -/
def beginn142 : Datum := ⟨2012, 2, 22⟩

/-- Frühester Tag der modellierten Fassungen des § 135. -/
def beginn135 : Datum := ⟨2025, 6, 30⟩

/-- Beginn des Vorbehalts der Satzung in § 135 Abs 1. -/
def beginn135neu : Datum := ⟨2026, 11, 14⟩

/-! ## § 129: Bildung und Ausscheiden -/

/-- Die Art der Angelegenheiten, die der Verband besorgen soll. -/
inductive Aufgabe where
  /-- Hoheitsverwaltung (lit a). -/
  | hoheit
  /-- Gemeinde als Träger von Privatrechten (lit b). -/
  | privat
  deriving DecidableEq, Repr

/-- § 129 Abs 1 lit a und b: Liegt die sachliche Voraussetzung vor? Bei Hoheitsverwaltung darf die Selbstverwaltung nicht gefährdet sein, bei
    Privatwirtschaft muss Sparsamkeit, Wirtschaftlichkeit oder Zweckmäßigkeit im Interesse der Gemeinden liegen. -/
def voraussetzung129 (stichtag : Datum) (a : Aufgabe) (funktionGefaehrdet imInteresse : Wertung) : Option Wertung :=
  seit beginn129 stichtag (match a with | .hoheit => funktionGefaehrdet.nicht | .privat => imInteresse)

/-- **Bei Hoheitsaufgaben kommt es nicht auf die Wirtschaftlichkeit an, bei Privatwirtschaft nicht auf die Gefährdung.** -/
theorem voraussetzung_je_art (s : Datum) (g i g' i' : Wertung) :
    voraussetzung129 s .hoheit g i = voraussetzung129 s .hoheit g i' ∧
    voraussetzung129 s .privat g i = voraussetzung129 s .privat g' i := by
  exact ⟨rfl, rfl⟩

example : voraussetzung129 ⟨2027, 1, 4⟩ .hoheit .nein .nein = some .ja ∧ voraussetzung129 ⟨2027, 1, 4⟩ .hoheit .ja .ja = some .nein ∧
    voraussetzung129 ⟨2027, 1, 4⟩ .hoheit .offen .ja = some .offen ∧ voraussetzung129 ⟨2027, 1, 4⟩ .privat .ja .ja = some .ja ∧
    voraussetzung129 ⟨2027, 1, 4⟩ .privat .nein .nein = some .nein ∧ voraussetzung129 ⟨2021, 11, 19⟩ .privat .nein .ja = none := by
  decide +kernel

/-- § 129 Abs 3: Ist die Vereinbarung über die Bildung (oder eine Änderung) zustande gekommen? Übereinstimmende Beschlüsse aller beteiligten
    Gemeinderäte und die Genehmigung. Für die Auflösung gilt die Funktion nicht. -/
def vereinbarungWirksam (stichtag : Datum) (beschluesse gemeinden : Nat) (genehmigt : Bool) : Option Wertung :=
  seit beginn129 stichtag
    (if gemeinden < 2 ∨ gemeinden < beschluesse then .offen else Wertung.ofBool (decide (beschluesse = gemeinden) && genehmigt))

/-- **Fehlt auch nur ein Gemeinderatsbeschluss, kommt die Vereinbarung nicht zustande.** -/
theorem ein_beschluss_fehlt (s : Datum) (b g : Nat) (gen : Bool) (w : Wertung) (h : b < g) (h2 : 2 ≤ g)
    (hw : vereinbarungWirksam s b g gen = some w) : w = .nein := by
  unfold vereinbarungWirksam seit at hw
  have hne : ¬ (g < 2 ∨ g < b) := by omega
  have hbg : b ≠ g := by omega
  split at hw <;> simp [hbg, Wertung.ofBool] at hw
  exact hw.symm

example : vereinbarungWirksam ⟨2027, 1, 4⟩ 3 3 true = some .ja ∧ vereinbarungWirksam ⟨2027, 1, 4⟩ 2 3 true = some .nein ∧
    vereinbarungWirksam ⟨2027, 1, 4⟩ 3 3 false = some .nein ∧ vereinbarungWirksam ⟨2027, 1, 4⟩ 4 3 true = some .offen ∧
    vereinbarungWirksam ⟨2027, 1, 4⟩ 1 1 true = some .offen ∧ vereinbarungWirksam ⟨2021, 11, 19⟩ 3 3 true = none := by decide +kernel

example : (Wertung.nein : Wertung) = .nein :=
  ein_beschluss_fehlt ⟨2027, 1, 4⟩ 2 3 true .nein (by omega) (by omega) (by decide +kernel)

/-- § 129 Abs 5: Darf die Landesregierung auf Antrag das Ausscheiden verordnen? Nur wenn eine einvernehmliche Änderung nicht zustande kam, der
    Antrag gestellt ist und alle drei Voraussetzungen vorliegen (`ja` heißt: sie darf; das Gesetz sagt ‚kann‘). -/
def ausscheidenVerordnenMoeglich (stichtag : Datum) (einvernehmenGescheitert antrag : Bool) (unzumutbar bestandUngefaehrdet abs1Weiter : Wertung) :
    Option Wertung :=
  seit beginn129 stichtag
    (if einvernehmenGescheitert && antrag then unzumutbar.und (bestandUngefaehrdet.und abs1Weiter) else .nein)

example : ausscheidenVerordnenMoeglich ⟨2027, 1, 4⟩ true true .ja .ja .ja = some .ja ∧
    ausscheidenVerordnenMoeglich ⟨2027, 1, 4⟩ true true .ja .nein .ja = some .nein ∧
    ausscheidenVerordnenMoeglich ⟨2027, 1, 4⟩ true true .offen .ja .ja = some .offen ∧
    ausscheidenVerordnenMoeglich ⟨2027, 1, 4⟩ false true .ja .ja .ja = some .nein ∧
    ausscheidenVerordnenMoeglich ⟨2027, 1, 4⟩ true false .ja .ja .ja = some .nein := by decide +kernel

/-! ## § 134: Verbandsausschuss -/

/-- Ob ein Verbandsausschuss besteht. -/
inductive Ausschuss where
  /-- Zu bilden. -/
  | pflicht
  /-- Darf gebildet werden. -/
  | zulaessig
  /-- Im Gesetz nicht vorgesehen. -/
  | nichtVorgesehen
  /-- Hängt an der Wertung zur Entlastung. -/
  | offen
  deriving DecidableEq, Repr

/-- § 134 Abs 1: Verbandsausschuss nach der Zahl der Gemeinden und der Entlastung der Versammlung. -/
def ausschuss (gemeinden : Nat) (entlastung : Wertung) : Ausschuss :=
  if 12 < gemeinden then .pflicht
  else if 7 < gemeinden then
    (match entlastung with | .ja => .zulaessig | .nein => .nichtVorgesehen | .offen => .offen)
  else .nichtVorgesehen

/-- **Ab dreizehn Gemeinden ist der Ausschuss Pflicht, gleichgültig ob er entlastet.** -/
theorem ausschuss_ab_dreizehn (g : Nat) (e : Wertung) : ausschuss g e = .pflicht ↔ 13 ≤ g := by
  unfold ausschuss
  cases e <;> repeat' split
  all_goals simp
  all_goals omega

example : ausschuss 13 .nein = .pflicht := (ausschuss_ab_dreizehn 13 .nein).mpr (by omega)
example : ausschuss 12 .ja = .zulaessig ∧ ausschuss 12 .nein = .nichtVorgesehen ∧ ausschuss 8 .offen = .offen ∧
    ausschuss 7 .ja = .nichtVorgesehen ∧ ausschuss 13 .nein = .pflicht := by decide

/-! ## § 135 Abs 1: Weitere Vertreter -/

/-- § 135 Abs 1: Höchstzahl der weiteren Vertreter, die eine Gemeinde zusätzlich zum Bürgermeister zu entsenden hat, nach ihrem Anteil an
    der Mittelaufbringung in Hundertstel Prozent (2000 = 20 v. H.): einer je angefangene 10 v. H. über 20 v. H. -/
def hoechstensNachAnteil (anteilBp : Nat) : Nat := if anteilBp ≤ 2000 then 0 else (anteilBp - 2000 + 999) / 1000

/-- § 135 Abs 1 mit Geltung: `none` vor dem 30. Juni 2025 und, seit dem 14. November 2026, wenn die Satzung etwas anderes bestimmt
    (dann gilt die Satzung, die das Modell nicht kennt). -/
def hoechstensWeitere (stichtag : Datum) (satzungBestimmtAnderes : Bool) (anteilBp : Nat) : Option Nat :=
  if Datum.lt stichtag beginn135 then none
  else if Datum.le beginn135neu stichtag && satzungBestimmtAnderes then none
  else some (hoechstensNachAnteil anteilBp)

/-- **Mehr Anteil ergibt nie weniger Vertreter.** -/
theorem hoechstens_monoton {a b : Nat} (h : a ≤ b) : hoechstensNachAnteil a ≤ hoechstensNachAnteil b := by
  unfold hoechstensNachAnteil
  repeat' split
  · omega
  · exact Nat.zero_le _
  · omega
  · exact Nat.div_le_div_right (by omega)

example : hoechstensNachAnteil 3000 ≤ hoechstensNachAnteil 3001 := hoechstens_monoton (by omega)

/-- **Die Höchstzahl ist genau dann größer als null, wenn die Gemeinde mehr als 20 v. H. trägt.** -/
theorem weitere_gdw (a : Nat) : 0 < hoechstensNachAnteil a ↔ 2000 < a := by
  unfold hoechstensNachAnteil
  split
  · constructor <;> omega
  · rw [Nat.div_pos_iff]; omega

example : 0 < hoechstensNachAnteil 2001 := (weitere_gdw 2001).mpr (by omega)

/-- Beide Seiten der Stufen: 20 %: keine; 20,01 %: einer; 30 %: einer; 30,01 %: zwei; 100 %: acht. -/
example : hoechstensWeitere ⟨2027, 1, 4⟩ false 2000 = some 0 ∧ hoechstensWeitere ⟨2027, 1, 4⟩ false 2001 = some 1 ∧
    hoechstensWeitere ⟨2027, 1, 4⟩ false 3000 = some 1 ∧ hoechstensWeitere ⟨2027, 1, 4⟩ false 3001 = some 2 ∧
    hoechstensWeitere ⟨2027, 1, 4⟩ false 10000 = some 8 ∧ hoechstensWeitere ⟨2027, 1, 4⟩ true 5000 = none ∧
    hoechstensWeitere ⟨2026, 11, 13⟩ true 5000 = some 3 ∧ hoechstensWeitere ⟨2026, 11, 14⟩ true 5000 = none ∧
    hoechstensWeitere ⟨2025, 6, 29⟩ false 5000 = none ∧ hoechstensWeitere ⟨2025, 6, 30⟩ false 5000 = some 3 := by decide +kernel

/-! ## § 135 Abs 3 und 5, § 136 Abs 2: Beschlussfähigkeit und Mehrheit -/

/-- § 135 Abs 3: Beschlussfähigkeit der Versammlung. In der zweiten Sitzung, einberufen nach Abs 3 Satz 3, kommt es auf die Zahl nicht
    an; die Ladung wird in beiden Fällen vorausgesetzt. `satzungAnders`: Die Satzung bestimmt anderes, das das Modell nicht kennt.
    `none` vor dem 30. Juni 2025. -/
def versammlungBeschlussfaehig (stichtag : Datum) (satzungAnders zweiteSitzung eingeladen obmannOderStellvertreter : Bool)
    (anwesend mitglieder : Nat) : Option Wertung :=
  seit beginn135 stichtag
    (if mitglieder = 0 ∨ mitglieder < anwesend ∨ satzungAnders then .offen
     else if !eingeladen then .nein
     else if zweiteSitzung then (if obmannOderStellvertreter && decide (0 < anwesend) then .ja else .offen)
     else Wertung.ofBool (obmannOderStellvertreter && mehrAlsHaelfteDerMitglieder anwesend mitglieder))

/-- **In der zweiten Sitzung kommt es auf die Zahl der Anwesenden nicht an** (mit Obmann oder Stellvertreter, ohne abweichende Satzung). -/
theorem zweite_ohne_quorum (s : Datum) (hs : Datum.le beginn135 s = true) (a m : Nat) (h : 0 < a) (ha : a ≤ m) :
    versammlungBeschlussfaehig s false true true true a m = some .ja := by
  have hne : ¬ (m = 0 ∨ m < a) := by omega
  simp [versammlungBeschlussfaehig, seit, hs, hne, h]

example : versammlungBeschlussfaehig ⟨2027, 1, 4⟩ false true true true 1 9 = some .ja := zweite_ohne_quorum _ (by decide) 1 9 (by omega) (by omega)

example : versammlungBeschlussfaehig ⟨2027, 1, 4⟩ false false true true 5 9 = some .ja ∧
    versammlungBeschlussfaehig ⟨2027, 1, 4⟩ false false true true 5 10 = some .nein ∧
    versammlungBeschlussfaehig ⟨2027, 1, 4⟩ false false true false 9 9 = some .nein ∧
    versammlungBeschlussfaehig ⟨2027, 1, 4⟩ false false false true 9 9 = some .nein ∧
    versammlungBeschlussfaehig ⟨2027, 1, 4⟩ false false true true 10 9 = some .offen ∧
    versammlungBeschlussfaehig ⟨2027, 1, 4⟩ false true true false 3 9 = some .offen ∧
    versammlungBeschlussfaehig ⟨2027, 1, 4⟩ false true true true 0 9 = some .offen ∧
    versammlungBeschlussfaehig ⟨2027, 1, 4⟩ true false true true 5 10 = some .offen ∧
    versammlungBeschlussfaehig ⟨2025, 6, 29⟩ false false true true 5 9 = none := by decide +kernel

/-- § 135 Abs 3 und 5: Ergebnis einer Abstimmung: in der Sitzung Mehrheit der Anwesenden; im Umlaufweg, der nur in dringenden Fällen offensteht,
    Mehrheit aller Mitglieder, denn die nicht abgegebene Stimme gilt als Ablehnung (Lesart). Verlangt die Satzung für die Mehrheit
    Strengeres, ist nur die Ablehnung sicher. `dringend` wird nur im Umlaufweg gelesen. Vorausgesetzt und nicht geprüft: die
    Beschlussfähigkeit (`versammlungBeschlussfaehig`) und im Umlaufweg die Zuleitung des Antrags an alle Mitglieder. `none` vor dem 30. Juni 2025. -/
def beschlussVersammlung (stichtag : Datum) (satzungStrenger umlauf : Bool) (dringend : Wertung) (ja anwesend mitglieder : Nat) :
    Option Ergebnis :=
  seit beginn135 stichtag
    (match einfacheMehrheit ja (if umlauf then mitglieder else anwesend) with
     | .angenommen =>
       (match (if umlauf then dringend else .ja) with
        | .nein => .abgelehnt
        | .offen => .offen
        | .ja => if satzungStrenger then .offen else .angenommen)
     | r => r)

/-- Beispiel: vier Ja bei fünf Anwesenden genügen in der Sitzung, im Umlauf bei neun Mitgliedern nicht. -/
example : beschlussVersammlung ⟨2027, 1, 4⟩ false false .nein 4 5 9 = some .angenommen ∧
    beschlussVersammlung ⟨2027, 1, 4⟩ false true .ja 4 5 9 = some .abgelehnt ∧
    beschlussVersammlung ⟨2027, 1, 4⟩ false true .ja 5 0 9 = some .angenommen ∧
    beschlussVersammlung ⟨2027, 1, 4⟩ false true .nein 5 0 9 = some .abgelehnt ∧
    beschlussVersammlung ⟨2027, 1, 4⟩ false true .offen 5 0 9 = some .offen ∧
    beschlussVersammlung ⟨2027, 1, 4⟩ true false .ja 4 5 9 = some .offen ∧
    beschlussVersammlung ⟨2027, 1, 4⟩ true true .ja 4 5 9 = some .abgelehnt ∧
    beschlussVersammlung ⟨2022, 6, 1⟩ false true .ja 5 0 9 = none := by decide +kernel

/-- § 135 Abs 3: Die weitere Sitzung ist innerhalb von zwei Wochen einzuberufen. `none` vor dem 30. Juni 2025. -/
def weitereSitzungRechtzeitig (erste einberufen : Datum) : Option Wertung :=
  seit beginn135 erste (binnenTagen erste einberufen 14)

example : weitereSitzungRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 1, 18⟩ = some .ja ∧ weitereSitzungRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 1, 19⟩ = some .nein ∧
    weitereSitzungRechtzeitig ⟨2022, 6, 1⟩ ⟨2022, 6, 2⟩ = none := by
  decide +kernel

/-- § 136 und § 137 Abs 2: Anwesenheit von Obmann oder Stellvertreter: abwesend, anwesend als Vertreter einer Verbandsgemeinde (mit Stimme) oder
    anwesend ohne solche Vertretung (nur beratend). -/
inductive Leitung where
  | abwesend
  | mitStimme
  | beratend
  deriving DecidableEq, Repr

/-- Zahlt die Person zu den Stimmberechtigten? -/
def Leitung.stimmen : Leitung → Nat
  | .mitStimme => 1
  | _ => 0

/-- § 136 Abs 2: Der Verbandsausschuss ist beschlussfähig, wenn alle geladen sind, der Obmann oder sein Stellvertreter anwesend ist und
    insgesamt mindestens drei Stimmberechtigte; ein Obmann, der keine Gemeinde vertritt, zählt nach § 137 Abs 2 nicht mit.
    `satzungAnders`: Die Satzung bestimmt anderes, das das Modell nicht kennt. -/
def ausschussBeschlussfaehig (satzungAnders eingeladen : Bool) (obmann stellvertreter : Leitung) (weitereStimmberechtigte : Nat) : Wertung :=
  if satzungAnders then .offen
  else Wertung.ofBool (eingeladen && (obmann != .abwesend || stellvertreter != .abwesend) &&
    decide (3 ≤ obmann.stimmen + stellvertreter.stimmen + weitereStimmberechtigte))

/-- **Ein externer Obmann ohne Gemeindevertretung füllt die Zahl drei nicht auf.** -/
theorem beratender_zaehlt_nicht (e : Bool) (s : Leitung) (w : Nat) (h : s.stimmen + w < 3) :
    ausschussBeschlussfaehig false e .beratend s w = .nein := by
  have h0 : Leitung.stimmen .beratend = 0 := rfl
  have h3 : ¬ (3 ≤ Leitung.stimmen .beratend + s.stimmen + w) := by rw [h0]; omega
  unfold ausschussBeschlussfaehig
  rw [decide_eq_false h3, Bool.and_false]
  rfl

example : ausschussBeschlussfaehig false true .beratend .abwesend 2 = .nein := beratender_zaehlt_nicht _ _ _ (by decide)
example : ausschussBeschlussfaehig false true .mitStimme .abwesend 2 = .ja ∧ ausschussBeschlussfaehig false true .beratend .abwesend 3 = .ja ∧
    ausschussBeschlussfaehig false true .abwesend .mitStimme 1 = .nein ∧ ausschussBeschlussfaehig false true .abwesend .abwesend 5 = .nein ∧
    ausschussBeschlussfaehig false false .mitStimme .mitStimme 5 = .nein ∧
    ausschussBeschlussfaehig true true .mitStimme .abwesend 2 = .offen := by decide

/-- § 138 und § 133 Abs 1 lit b: Passen Zahl und Gemeinderatsmandat im Überprüfungsausschuss? Die Satzung setzt die Zahl fest, mindestens
    drei; schweigt sie (`none`), sind es drei. Alle müssen Gemeinderatsmitglieder sein. `true` heißt nur das: Wer nach § 140 in Verbindung
    mit § 109 Abs 1 nicht angehören darf (etwa der Verbandsobmann oder sein Stellvertreter), ist nicht geprüft. -/
def ueberpruefungsausschussZahlUndMandat (satzungsZahl : Option Nat) (mitglieder mitGemeinderatsmandat : Nat) : Bool :=
  decide (mitglieder = max 3 (satzungsZahl.getD 3)) && decide (mitGemeinderatsmandat = mitglieder)

example : ueberpruefungsausschussZahlUndMandat none 3 3 = true ∧ ueberpruefungsausschussZahlUndMandat (some 3) 3 3 = true ∧
    ueberpruefungsausschussZahlUndMandat (some 2) 3 3 = true ∧ ueberpruefungsausschussZahlUndMandat (some 2) 2 2 = false ∧
    ueberpruefungsausschussZahlUndMandat (some 4) 3 3 = false ∧ ueberpruefungsausschussZahlUndMandat (some 4) 4 4 = true ∧
    ueberpruefungsausschussZahlUndMandat none 3 2 = false := by decide

/-! ## § 141: Haftung, Umlage und Aufteilung -/

/-- § 141 Abs 2: Der Gläubiger kann von jeder einzelnen Gemeinde die ganze Forderung verlangen; was schon gezahlt ist, nicht noch einmal. -/
def einforderbarCent (stichtag : Datum) (forderung bereitsGezahlt : Nat) : Option Nat :=
  seit beginn141 stichtag (forderung - bereitsGezahlt)

example : einforderbarCent ⟨2027, 1, 4⟩ 1000 0 = some 1000 ∧ einforderbarCent ⟨2027, 1, 4⟩ 1000 400 = some 600 ∧
    einforderbarCent ⟨2019, 7, 11⟩ 1000 0 = none := by decide +kernel

/-- § 141 Abs 3 Satz 2: Die Vorauszahlungen des folgenden Jahres sind bis spätestens 31. Oktober mitzuteilen; an einem freien Tag offen. -/
def vorauszahlungMitgeteilt (jahr : Nat) (mitgeteilt : Datum) : Wertung :=
  if jahr < 2000 ∨ Datum.lt ⟨jahr, 10, 31⟩ beginn141 then .offen else Grundlagen.Fristende.rechtzeitigMitOderOhneVerschiebung ⟨jahr, 10, 31⟩ mitgeteilt

/-- 31. Oktober 2027 ist ein Sonntag: bis Sonntag ja, am Montag (1. November, Feiertag) und Dienstag (2. November) offen. -/
example : vorauszahlungMitgeteilt 2027 ⟨2027, 10, 31⟩ = .ja ∧ vorauszahlungMitgeteilt 2027 ⟨2027, 11, 2⟩ = .offen ∧
    vorauszahlungMitgeteilt 2027 ⟨2027, 11, 3⟩ = .nein ∧ vorauszahlungMitgeteilt 2026 ⟨2026, 10, 31⟩ = .ja ∧
    vorauszahlungMitgeteilt 2019 ⟨2019, 10, 31⟩ = .ja ∧ vorauszahlungMitgeteilt 2018 ⟨2018, 10, 31⟩ = .offen := by decide +kernel

/-- § 141 Abs 3 Satz 4: Der Antrag auf Festsetzung ist binnen sechs Wochen nach Zustellung der Mitteilung zu stellen. Zustellungen vor dem
    12. Juli 2019 sind `offen`. `antrag` ist der Tag, der für die Frist zählt: Bei Aufgabe zur Post ist das nach § 33 Abs 3 AVG der Tag
    der Aufgabe, nicht der des Einlangens. Berührt die Frist den Zeitraum vom 22. März bis 30. April 2020, ist ein sonst verspäteter Antrag bis
    zum verlängerten Ende `offen` (COVID-19-VwBG § 2 Abs 1 Z 1; Lesart im Kopf). -/
def festsetzungsantragRechtzeitig (zustellung antrag : Datum) : Wertung :=
  if Datum.lt zustellung beginn141 then .offen
  else
    let ende := zustellung.plusTage 42
    GrundverkehrFrist.offenBis (binnenTagen zustellung antrag 42) (GrundverkehrFrist.beruehrt2020 zustellung ende)
      (GrundverkehrFrist.endeAvgOderArt5 (GrundverkehrFrist.verlaengertAntrag zustellung ende)) antrag

/-- § 141 Abs 3 Satz 5: Gilt die Mitteilung am Tag `heute` als Rückstandsausweis? Ein rechtzeitiger Antrag (`antrag` ist sein Tag) schließt das
    aus; ein verspäteter zählt wie keiner; ohne rechtzeitigen Antrag erst, wenn die Frist abgelaufen ist. -/
def giltAlsRueckstandsausweis (zustellung heute : Datum) (antrag : Option Datum) : Wertung :=
  let abgelaufen : Wertung :=
    match festsetzungsantragRechtzeitig zustellung heute with
    | .ja => .nein
    | .nein => .ja
    | .offen => .offen
  match antrag with
  | none => abgelaufen
  | some d =>
    match festsetzungsantragRechtzeitig zustellung d with
    | .ja => .nein
    | .nein => abgelaufen
    | .offen => .offen

/-- Zustellung am Montag, dem 4. Jänner 2027: sechs Wochen enden am Montag, dem 15. Februar 2027. -/
example : festsetzungsantragRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 2, 15⟩ = .ja ∧ festsetzungsantragRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 2, 16⟩ = .nein ∧
    giltAlsRueckstandsausweis ⟨2027, 1, 4⟩ ⟨2027, 2, 15⟩ none = .nein ∧ giltAlsRueckstandsausweis ⟨2027, 1, 4⟩ ⟨2027, 2, 16⟩ none = .ja ∧
    giltAlsRueckstandsausweis ⟨2027, 1, 4⟩ ⟨2027, 2, 16⟩ (some ⟨2027, 2, 15⟩) = .nein ∧
    giltAlsRueckstandsausweis ⟨2027, 1, 4⟩ ⟨2027, 6, 1⟩ (some ⟨2027, 6, 1⟩) = .ja ∧
    giltAlsRueckstandsausweis ⟨2019, 7, 11⟩ ⟨2027, 1, 4⟩ none = .offen := by decide +kernel

/-- Zustellung am 1. März 2020: Ohne Frühjahr 2020 wäre die Frist am Dienstag, dem 14. April, abgelaufen. Der Antrag vom 20. April ist `offen`,
    und auch der Rückstandsausweis steht nicht fest; bei einer Zustellung am 4. Jänner 2027 ist derselbe Abstand `nein`. -/
theorem festsetzung_fruehjahr_2020 :
    festsetzungsantragRechtzeitig ⟨2020, 3, 1⟩ ⟨2020, 4, 20⟩ = .offen ∧
    giltAlsRueckstandsausweis ⟨2020, 3, 1⟩ ⟨2020, 4, 20⟩ none = .offen ∧
    giltAlsRueckstandsausweis ⟨2020, 3, 1⟩ ⟨2020, 6, 30⟩ (some ⟨2020, 4, 20⟩) = .offen ∧
    giltAlsRueckstandsausweis ⟨2020, 3, 1⟩ ⟨2020, 6, 30⟩ none = .ja ∧
    festsetzungsantragRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 2, 23⟩ = .nein := by decide +kernel

/-- Grenzen: Eine Zustellung am 9. Februar 2020 führt an den 22. März (Sonntag), die Frist berührt das Frühjahr; eine am 8. Februar nicht.
    Am ersten Tag der Fassung (12. Juli 2019) wird schon gerechnet. -/
example : festsetzungsantragRechtzeitig ⟨2020, 2, 9⟩ ⟨2020, 3, 24⟩ = .offen ∧ festsetzungsantragRechtzeitig ⟨2020, 2, 8⟩ ⟨2020, 3, 24⟩ = .nein ∧
    festsetzungsantragRechtzeitig ⟨2019, 7, 12⟩ ⟨2019, 7, 12⟩ = .ja := by decide +kernel

/-- § 141 Abs 4: Reine Rechnung: Anteil nach dem Beitrag, auf Cent abgerundet (mit Vorbehalt der Satzung: `aufteilungCent`). -/
def anteilCent (rest beitrag summe : Nat) : Nat := rest * beitrag / summe

/-- § 141 Abs 4: Das verbleibende Vermögen. -/
def restCent (vermoegen verbindlichkeiten : Nat) : Nat := vermoegen - verbindlichkeiten

private theorem summe_anteile_mal (rest s : Nat) : ∀ l : List Nat,
    (l.map (fun b => anteilCent rest b s)).sum * s ≤ rest * l.sum
  | [] => by simp
  | b :: l => by
    have ih := summe_anteile_mal rest s l
    have h := Nat.div_mul_le_self (rest * b) s
    simp only [List.map_cons, List.sum_cons, Nat.add_mul, Nat.mul_add]
    exact Nat.add_le_add h ih

/-- **Die Aufteilung nach Beiträgen verteilt nie mehr als das verbleibende Vermögen** (für jede Liste von Beiträgen). -/
theorem aufteilung_nie_mehr (rest : Nat) (l : List Nat) : (l.map (fun b => anteilCent rest b l.sum)).sum ≤ rest := by
  rcases Nat.eq_zero_or_pos l.sum with h | h
  · have h0 : ∀ l' : List Nat, (l'.map (fun b => anteilCent rest b 0)).sum = 0 := by
      intro l'
      induction l' with
      | nil => rfl
      | cons x xs ih => simpa [anteilCent] using ih
    rw [h, h0]
    exact Nat.zero_le _
  · exact Nat.le_of_mul_le_mul_right (summe_anteile_mal rest l.sum l) h

example : ([1, 1, 1].map (fun b => anteilCent 100 b 3)).sum ≤ 100 := aufteilung_nie_mehr 100 [1, 1, 1]
example : anteilCent 100 1 3 = 33 ∧ anteilCent 100 3 4 = 75 ∧ restCent 500 800 = 0 ∧ restCent 800 500 = 300 := by decide

/-- § 141 Abs 4 Satz 2 mit dem Vorbehalt der Satzung: Anteil einer Gemeinde am verbleibenden Vermögen; `none` vor dem 12. Juli 2019 und
    wenn die Satzung anderes bestimmt. -/
def aufteilungCent (stichtag : Datum) (satzungBestimmtAnderes : Bool) (rest beitrag summe : Nat) : Option Nat :=
  if Datum.lt stichtag beginn141 ∨ satzungBestimmtAnderes then none else some (anteilCent rest beitrag summe)

example : aufteilungCent ⟨2027, 1, 4⟩ false 100 3 4 = some 75 ∧ aufteilungCent ⟨2027, 1, 4⟩ true 100 3 4 = none ∧
    aufteilungCent ⟨2019, 7, 11⟩ false 100 3 4 = none := by decide +kernel

/-! ## § 142: Aufsicht -/

/-- Wovon der Verband Angelegenheiten besorgt. -/
inductive Bereich where
  /-- Eigener Wirkungsbereich aus der Landesvollziehung. -/
  | eigenLand
  /-- Eigener Wirkungsbereich aus der Bundesvollziehung. -/
  | eigenBund
  /-- Übertragener Wirkungsbereich. -/
  | uebertragen
  deriving DecidableEq, Repr

/-- § 142 Abs 1 und 2: Unterliegt eine Frage der Aufsicht des Landes? `organisation` sagt, ob es um §§ 133 bis 141 oder die Satzung geht. -/
def unterliegtAufsicht (stichtag : Datum) (b : Bereich) (organisation : Bool) : Option Bool :=
  seit beginn142 stichtag (match b with | .eigenLand => true | _ => organisation)

/-- **Außerhalb der Landesvollziehung reicht die Aufsicht nur so weit wie die Organisationsregeln.** -/
theorem aufsicht_nur_organisation (s : Datum) (b : Bereich) (hb : b ≠ .eigenLand) (o w : Bool)
    (h : unterliegtAufsicht s b o = some w) : w = o := by
  unfold unterliegtAufsicht seit at h
  cases b
  · exact absurd rfl hb
  all_goals (split at h <;> simp at h; exact h.symm)

example : unterliegtAufsicht ⟨2027, 1, 4⟩ .eigenBund false = some false ∧ unterliegtAufsicht ⟨2027, 1, 4⟩ .eigenLand false = some true ∧
    unterliegtAufsicht ⟨2027, 1, 4⟩ .uebertragen true = some true ∧ unterliegtAufsicht ⟨2012, 2, 21⟩ .eigenLand true = none := by
  decide +kernel

end AustrianLawLean.TirGO.Verband
