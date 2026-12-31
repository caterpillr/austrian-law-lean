import AustrianLawLean.Grundlagen.Fristende

/-!
# Salzburger Campingplatzgesetz (S.CampG): Begriff „Campingplatz“ und Erlöschen (§ 2 Z 2, § 7 Abs 2, § 12 S.CampG)

Fassung: RIS, Landesrecht Salzburg, Fassung vom 14. Dezember 2026, CC BY 4.0. Gesetz vom 24. April 2013 über das Campingplatzwesen im Land Salzburg (Salzburger Campingplatzgesetz – S.CampG), LGBl Nr 44/2013 (Gesetzesnummer `20000849`). Dokumentnummern: § 2 (`LSB40031099`, ab 1. August 2026; Vorfassungen `LSB40014877`, 1. Juli 2013 bis 30. September 2022, und `LSB40026097`, 1. Oktober 2022 bis 31. Juli 2026), § 7 (`LSB40014882`, ab 1. Juli 2013), § 12 (`LSB40014887`, ab 1. Juli 2013), § 16 (`LSB40031106`, ab 16. Juli 2026). Das Gesetz hat die Fassung LGBl Nr 64/2026; § 2 in dieser Fassung gilt nach § 16 Abs 10 ab dem auf die Kundmachung folgenden Monatsersten (1. August 2026). Das Außerkrafttreten des Gesetzes von 1966 regelt § 16 Abs 1; ein Außerkrafttreten des S.CampG selbst steht nicht im Text.

Zitate:
* **§ 2 Z 2 S.CampG (Auszug):** „Campingplatz: Grundstück(e) oder Grundstücksteil(e), die im Rahmen des Tourismus für Zwecke des Aufstellens von Zelten, Wohnmobilen, Wohnwagen oder Mobilheimen oder des Überlassens aufgestellter Wohnwagen oder Mobilheime … bereitgestellt oder genutzt werden. Eine Bereitstellung bzw Nutzung muss länger als eine Woche im Kalenderjahr erfolgen, auf mindestens zehn Gäste ausgerichtet sein und mindestens sechs Stellplätze umfassen; beim Aufstellen oder Überlassen von Mobilheimen gilt diese Voraussetzung bereits ab dem ersten Stellplatz mit Mobilheim als erfüllt.“
* **§ 7 Abs 2 S.CampG:** „Die Bewilligung erlischt, wenn das Vorhaben nicht binnen fünf Jahren nach Eintritt der Rechtkraft verwirklicht ist.“
* **§ 12 Abs 1 lit c S.CampG:** „… der Betrieb über mehr als drei Jahre nicht mehr ausgeübt worden ist und dies von der Behörde mit Bescheid festgestellt wird.“
* **§ 12 Abs 2 S.CampG:** „Die Einrichtungen sind binnen angemessener Frist, längstens jedoch binnen drei Jahren ab Erlöschen des Betriebsrechts zu beseitigen.“
* **§ 12 Abs 3 S.CampG:** „Die Fristen gemäß Abs 1 lit c und Abs 2 können über Ansuchen einmalig um zwei Jahre verlängert werden, wenn dafür besonders berücksichtigungswürdige Gründe glaubhaft gemacht werden.“

Frühere Fassungen von § 2 Z 2 (RIS, Fassung vom 1. Juli 2013 und vom 1. Oktober 2022, abgefragt am 26. 12. 2026):
* **1. Juli 2013 (`LSB40014877`, Auszug):** „… für wenigstens zehn Gäste länger als eine Woche …“; keine Mindestzahl an Stellplätzen.
* **1. Oktober 2022 (`LSB40026097`, Auszug):** „Eine Bereitstellung bzw Nutzung muss länger als eine Woche im Kalenderjahr erfolgen, auf mindestens zehn Gäste ausgerichtet sein und mindestens sechs Stellplätze umfassen.“ Keine Sonderregel für Mobilheime.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 14. Dezember 2026 im RIS (VwGH, Suchwort ‚Campingplatz‘, Treffer zum Salzburger Gesetz):
* **VwGH 14. August 2020, Ro 2020/06/0006 (ECLI:AT:VWGH:2020:RO2020060006.J01):** »Dem eindeutigen Wortlaut des § 2 Z 2 Slbg CampingplatzG 2013 nach ist ein Campingplatz ein Grundstück oder Grundstücksteil oder mehrere Grundstücke, das bzw. die zum Campen für wenigstens zehn Gäste länger als eine Woche bereitgestellt wird bzw. werden. … das Erfordernis ‚länger als eine Woche‘ bezieht sich aber auf die Bereitstellung und nicht auf die Dauer des Aufenthaltes der Gäste.« Das Modell folgt dieser Auslegung: die Woche ist eine Dauer der Bereitstellung im Kalenderjahr.
* **VwGH 30. September 2019, Ra 2019/01/0312 (ECLI:AT:VWGH:2019:RA2019010312.L10):** Die Definitionen von Campingplatz, Campieren und Stellplatz zeigen gemeinsam, dass auch das Aufstellen von Wohnmobilen als Zweck eines Campingplatzes gilt. Das Modell hat diesen Satz nicht übernommen, weil es Wohnmobile hier nicht unterscheidet.

Zu § 7 Abs 2 und § 12 keine Entscheidung gefunden. Am 26. 12. 2026 abgefragt: `ris.py judikatur "S.CampG §7" --gericht Vwgh`, `"Campingplatzgesetz Salzburg §7" --gericht Lvwg` und `"Campingplatz Bewilligung erlischt verwirklicht" --gericht Lvwg` (Trefferzahlen im Bericht); keine Entscheidung zur Fünfjahresfrist ausgewertet.

## Befunde

* **Die Woche ist die Dauer der Bereitstellung, nicht des Aufenthalts (`woche_grenze`):** Bei zehn Gästen und sechs Stellplätzen erfüllt eine Bereitstellung an acht Tagen im Jahr die Mengen-Voraussetzungen des § 2 Z 2 zweiter Satz, eine an sieben Tagen nicht. Die Aufenthaltsdauer der Gäste kommt im Modell nicht vor (VwGH Ro 2020/06/0006).
* **Die Stellplatz-Grenze fällt bei Mobilheimen weg (`sechs_grenze`, `mobilheim_ab_erstem`):** Mit Mobilheimen genügt ein Stellplatz für die Mengen-Voraussetzungen, die Gästezahl bleibt bei zehn (Lesart, siehe unten).
* **Die Bewilligung erlischt nach fünf Jahren, wenn das Vorhaben nicht verwirklicht ist (`erlischt_grenze`, `erlischt_wochenende`):** Die Frist läuft ab Rechtskraft in Kalendertagen; am letzten Tag besteht die Bewilligung noch, am Tag danach nicht mehr. Die Verwirklichung ist eine Handlung: Fällt der letzte Tag auf einen freien Tag, ist offen, ob die Frist auf den nächsten Werktag rückt (Lesart, siehe unten). Ist das Vorhaben bis zum rechnerisch letzten Tag verwirklicht, erlischt die Bewilligung nach § 7 Abs 2 nie (`erlischt_verwirklicht_nie`). Vorher rechnete die Funktion ganze Jahre und ließ die Bewilligung erst nach sechs Jahren erlöschen.
* **Das Betriebsrecht erlischt nach mehr als drei Jahren Stillstand, wenn die Behörde das mit Bescheid feststellt (`leerstand_grenze`):** Das Modell verknüpft die Schwelle mit der Feststellung durch Bescheid (`&& festgestellt`). Ist die Frist um zwei Jahre verlängert, liegt die Schwelle bei fünf Jahren (`leerstand_verlaengert`). Gerechnet wird in Kalendertagen ab dem letzten Betriebstag; ein Zeitablauf rückt nicht auf den nächsten Werktag. Vorher rechnete die Funktion ganze Jahre und verneinte das Erlöschen nach drei Jahren und einem Tag.
* **Die Beseitigungsfrist ist höchstens fünf Jahre (`beseitigung_hoechstens_fuenf`):** Drei Jahre, und einmal zwei weitere, wenn die Behörde verlängert.

**Annahmen (Lesarten):** (0) `mengenErfuellt` prüft nur den zweiten Satz von § 2 Z 2 (Dauer, Gäste, Stellplätze, Mobilheime). Der erste Satz (Bereitstellung oder Nutzung im Rahmen des Tourismus für die genannten Zwecke) ist vorausgesetzt, nicht geprüft; ein `true` heißt daher nicht schon „Campingplatz“, ein `false` aber „kein Campingplatz“ (bei Mobilheimen unter Lesart 2). Die Stellplätze benachbarter Grundstücke im räumlichen Naheverhältnis zählt der Anwender selbst zusammen (dritter Satz). (1a) `mengenErfuellt` gilt je nach Stichtag: vom 1. Juli 2013 bis 30. September 2022 ohne Mindestzahl an Stellplätzen, vom 1. Oktober 2022 bis 31. Juli 2026 mit mindestens sechs Stellplätzen (mit und ohne Mobilheim zusammengezählt, Lesart), seit 1. August 2026 mit der Mobilheim-Regel; vor dem 1. Juli 2013 (Salzburger Campingplatzgesetz 1966, nicht gelesen) gibt es `none`. Für Verfahren, die am 1. August 2026 anhängig waren, gelten die früheren Vorschriften (§ 16 Abs 11): dann ist als Stichtag ein Tag vor dem 1. August 2026 einzusetzen. (1) „länger als eine Woche“ ist ein Zeitraum von mehr als sieben Tagen im Kalenderjahr. (2) „diese Voraussetzung“ im Mobilheim-Satz meint die Zahl von sechs Stellplätzen; die Gästezahl von zehn bleibt. (3) Die Fristen laufen nach Kalenderjahren ab dem Ereignis (derselbe Tag, am 29. Februar der 28.). Bei § 7 Abs 2 sagt der Text nicht, ob ein Ende an einem freien Tag auf den nächsten Werktag rückt (§ 33 Abs 2 AVG gilt für Fristen im Verfahren, die Verwirklichung ist keine Verfahrenshandlung); das Modell gibt dort `offen`. § 12 Abs 1 lit c ist ein bloßer Zeitablauf und rückt nicht. (3a) Bewilligungen mit Rechtskraft vor dem 1. Juli 2013 sind nicht nach § 7 Abs 2 zu beurteilen (§ 16 Abs 2: bestehende Bewilligungen bleiben unberührt); das Modell sagt dort `offen`, ebenso nicht geprüft ist, ob ein am 1. Juli 2013 anhängiges Verfahren noch nach altem Recht entschieden wurde (§ 16 Abs 3). Eine Verlängerung der Fünfjahresfrist sieht das Gesetz nicht vor; § 12 Abs 3 verlängert nur die Fristen des § 12. (4) Die Verlängerung nach § 12 Abs 3 ist eine Entscheidung der Behörde, die das Modell als Tatsache (`verlaengert`) übernimmt; die Glaubhaftmachung ist eine Wertung und nicht modelliert. (5) Die Bewilligung erlischt nach § 7 Abs 2 nur, wenn das Vorhaben nicht verwirklicht ist; das Modell nimmt die Verwirklichung als Tatsache (`verwirklicht`) auf.

## Nicht modelliert

Der erste Satz von § 2 Z 2 (Tourismus, Zwecke, Abstellen von Kraftfahrzeugen), der dritte (Zusammenzählen der Stellplätze bei räumlichem Naheverhältnis, unabhängig vom Eigentümer) und der vierte (entgeltlich oder unentgeltlich, öffentlich oder für geladene Gäste: gleichgültig). Die übrigen Begriffe in § 2 (Campieren, Zelt, Wohnmobil, Wohnwagen, Zubehör, Einrichtung, wesentliche Änderung), die Ausnahmen in § 1 Abs 2 und das Campieren außerhalb nach § 13 (`SbgCampG.Ausserhalb`). Ansuchen und Bewilligung (§§ 4, 5) stehen in `SbgCampG.Bewilligung`, Wohnmobil-Campingplätze (§§ 2 Z 2a, 12a) in `SbgCampG.Wohnmobil`, §§ 8 bis 11 in `SbgCampG.Betrieb`, Erlöschen und Einstellung in `SbgCampG.Verfahren`, die Strafen in `SbgCampG.Strafen`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 2 Z 2, 7 Abs 2, 12, 16 S.CampG, VwGH Ro 2020/06/0006 | `woche_grenze`, `gaeste_grenze`, `sechs_grenze`, `mobilheim_ab_erstem`, `stellplaetze_je_fassung`, `erlischt_grenze`, `erlischt_wochenende`, `leerstand_grenze`, `erlischt_verwirklicht_nie`, `beseitigung_hoechstens_fuenf`

namespace AustrianLawLean.SbgCampG.Begriff

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Begriff „Campingplatz“ (§ 2 Z 2) -/

/-- Die für den Begriff nötigen Tatsachen einer Bereitstellung. Alle Felder ohne Voreinstellung. -/
structure Bereitstellung where
  tageImJahr : Nat
  gaeste : Nat
  stellplaetze : Nat
  mobilheimStellplaetze : Nat

/-- Ab diesem Tag gilt das S.CampG (§ 16 Abs 1). -/
def inKraftSeit : Datum := ⟨2013, 7, 1⟩

/-- Ab diesem Tag verlangt § 2 Z 2 mindestens sechs Stellplätze (§ 16 Abs 5, LGBl Nr 52/2022). -/
def stellplatzGrenzeSeit : Datum := ⟨2022, 10, 1⟩

/-- Ab diesem Tag gilt die Mobilheim-Regel (§ 16 Abs 10, LGBl Nr 64/2026). -/
def mobilheimRegelSeit : Datum := ⟨2026, 8, 1⟩

/-- § 2 Z 2 zweiter Satz in der am `stichtag` geltenden Fassung (nur die Mengen-Voraussetzungen): mehr als eine Woche (Lesart: mehr als sieben Tage) im Kalenderjahr, mindestens zehn Gäste, seit 1. Oktober 2022 mindestens sechs Stellplätze (mit und ohne Mobilheim), seit 1. August 2026 genügt mit Mobilheimen ein Stellplatz für die Stellplatz-Zahl (Lesart). Vor dem 1. Juli 2013 `none`. Der erste Satz (im Rahmen des Tourismus, für die genannten Zwecke) ist nicht geprüft: `some false` heißt „kein Campingplatz“, `some true` nur „Mengen erfüllt“. -/
def mengenErfuellt (stichtag : Datum) (b : Bereitstellung) : Option Bool :=
  if Datum.lt stichtag inKraftSeit then none
  else some (decide (7 < b.tageImJahr) && decide (10 ≤ b.gaeste) &&
    (if Datum.lt stichtag stellplatzGrenzeSeit then true
     else if Datum.lt stichtag mobilheimRegelSeit then decide (6 ≤ b.stellplaetze + b.mobilheimStellplaetze)
     else decide (6 ≤ b.stellplaetze) || decide (1 ≤ b.mobilheimStellplaetze)))

/-- Der Beispielstichtag nach der letzten Änderung. -/
def heute : Datum := ⟨2026, 12, 26⟩

theorem woche_grenze :
    mengenErfuellt heute ⟨7, 10, 6, 0⟩ = some false ∧ mengenErfuellt heute ⟨8, 10, 6, 0⟩ = some true := by
  decide

theorem gaeste_grenze :
    mengenErfuellt heute ⟨8, 9, 6, 0⟩ = some false ∧ mengenErfuellt heute ⟨8, 10, 6, 0⟩ = some true := by
  decide

theorem sechs_grenze :
    mengenErfuellt heute ⟨8, 10, 5, 0⟩ = some false ∧ mengenErfuellt heute ⟨8, 10, 6, 0⟩ = some true := by
  decide

theorem mobilheim_ab_erstem :
    mengenErfuellt heute ⟨8, 10, 0, 1⟩ = some true ∧ mengenErfuellt heute ⟨8, 9, 0, 1⟩ = some false := by
  decide

theorem mobilheim_schwelle :
    mengenErfuellt heute ⟨8, 10, 0, 0⟩ = some false ∧ mengenErfuellt heute ⟨8, 10, 0, 1⟩ = some true := by
  decide

/-- **Satz (Fassungen, beide Grenztage):** Ohne Stellplätze genügen am 30. September 2022 zehn Gäste, am 1. Oktober 2022 nicht mehr; ein Platz mit einem Mobilheim-Stellplatz erfüllt die Mengen erst seit 1. August 2026; vor dem 1. Juli 2013 gibt es keine Antwort. -/
theorem stellplaetze_je_fassung :
    mengenErfuellt ⟨2022, 9, 30⟩ ⟨8, 10, 0, 0⟩ = some true ∧ mengenErfuellt ⟨2022, 10, 1⟩ ⟨8, 10, 0, 0⟩ = some false ∧
    mengenErfuellt ⟨2022, 10, 1⟩ ⟨8, 10, 3, 3⟩ = some true ∧ mengenErfuellt ⟨2022, 10, 1⟩ ⟨8, 10, 3, 2⟩ = some false ∧
    mengenErfuellt ⟨2026, 7, 31⟩ ⟨8, 10, 0, 1⟩ = some false ∧ mengenErfuellt ⟨2026, 8, 1⟩ ⟨8, 10, 0, 1⟩ = some true ∧
    mengenErfuellt ⟨2013, 6, 30⟩ ⟨8, 10, 6, 0⟩ = none ∧ mengenErfuellt ⟨2013, 7, 1⟩ ⟨8, 10, 6, 0⟩ = some true := by
  decide

/-! ## Erlöschen der Bewilligung (§ 7 Abs 2) -/

/-- § 7 Abs 2: die Bewilligung erlischt, wenn das Vorhaben nicht binnen fünf Jahren nach Eintritt der Rechtskraft verwirklicht ist. `verwirklicht` ist der Tag der Verwirklichung (`none`: nicht verwirklicht), `pruefTag` der Tag, an dem gefragt wird. Fällt der letzte Tag der Frist auf einen freien Tag, ist offen, ob sie auf den nächsten Werktag rückt. Rechtskraft vor dem 1. Juli 2013: `offen` (§ 16 Abs 2). -/
def bewilligungErlischt (rechtskraft : Datum) (verwirklicht : Option Datum) (pruefTag : Datum) : Wertung :=
  let ende := Datum.plusJahre rechtskraft 5
  let offenBis := AustrianLawLean.Grundlagen.Fristende.rechtzeitigMitOderOhneVerschiebung ende
  if Datum.lt rechtskraft inKraftSeit then .offen
  else
    let nichtVerwirklicht := Wertung.nicht (offenBis pruefTag)
    match verwirklicht with
    | none => nichtVerwirklicht
    | some v =>
      match offenBis v with
      | .ja => .nein
      | .offen => Wertung.und .offen nichtVerwirklicht
      | .nein => nichtVerwirklicht

/-- **Satz (fünf Jahre, beide Grenztage):** Rechtskraft am 10. März 2022: Am 10. März 2027 besteht die nicht verwirklichte Bewilligung noch, am 11. März 2027 ist sie erloschen; eine Verwirklichung am 10. März 2027 verhindert das, eine am 11. März 2027 nicht. -/
theorem erlischt_grenze :
    bewilligungErlischt ⟨2022, 3, 10⟩ none ⟨2027, 3, 10⟩ = .nein ∧ bewilligungErlischt ⟨2022, 3, 10⟩ none ⟨2027, 3, 11⟩ = .ja ∧
    bewilligungErlischt ⟨2022, 3, 10⟩ (some ⟨2027, 3, 10⟩) ⟨2028, 1, 1⟩ = .nein ∧
    bewilligungErlischt ⟨2022, 3, 10⟩ (some ⟨2027, 3, 11⟩) ⟨2028, 1, 1⟩ = .ja := by
  decide +kernel

/-- **Satz (freier letzter Tag):** Rechtskraft am 6. März 2022, die Frist endet am Samstag, dem 6. März 2027. Bis dahin besteht die Bewilligung, am Montag, dem 8. März, ist offen, ob die Frist verschoben ist, ab dem 9. März ist sie erloschen. Eine Verwirklichung am Montag lässt das Ergebnis offen. -/
theorem erlischt_wochenende :
    bewilligungErlischt ⟨2022, 3, 6⟩ none ⟨2027, 3, 6⟩ = .nein ∧ bewilligungErlischt ⟨2022, 3, 6⟩ none ⟨2027, 3, 8⟩ = .offen ∧
    bewilligungErlischt ⟨2022, 3, 6⟩ none ⟨2027, 3, 9⟩ = .ja ∧
    bewilligungErlischt ⟨2022, 3, 6⟩ (some ⟨2027, 3, 8⟩) ⟨2028, 1, 1⟩ = .offen ∧
    bewilligungErlischt ⟨2013, 6, 30⟩ none ⟨2028, 1, 1⟩ = .offen ∧ bewilligungErlischt ⟨2013, 7, 1⟩ none ⟨2028, 1, 1⟩ = .ja := by
  decide +kernel

/-- Ist das Vorhaben bis zum fünften Jahrestag der Rechtskraft verwirklicht, erlischt die Bewilligung nach § 7 Abs 2 nie, gleich an welchem Tag gefragt wird. -/
theorem erlischt_verwirklicht_nie (pruefTag : Datum) :
    bewilligungErlischt ⟨2022, 3, 10⟩ (some ⟨2027, 3, 10⟩) pruefTag = .nein := by
  have h : AustrianLawLean.Grundlagen.Fristende.rechtzeitigMitOderOhneVerschiebung (Datum.plusJahre ⟨2022, 3, 10⟩ 5) ⟨2027, 3, 10⟩ = .ja := by
    decide +kernel
  have h2 : Datum.lt ⟨2022, 3, 10⟩ inKraftSeit = false := by decide
  simp only [bewilligungErlischt, h, h2, Bool.false_eq_true, ite_false]

/-! ## Erlöschen des Betriebsrechts und Beseitigung (§ 12) -/

/-- § 12 Abs 1 lit c: mehr als drei Jahre ohne Betrieb, festgestellt mit Bescheid; die Frist kann nach § 12 Abs 3 einmal um zwei Jahre verlängert sein (Tatsache `verlaengert`). Der Stillstand zählt ab dem Tag nach dem letzten Betriebstag; „mehr als“ drei Jahre sind erst am Tag nach dem dritten Jahrestag erreicht. -/
def leerstandErloeschen (letzterBetriebstag pruefTag : Datum) (verlaengert festgestellt : Bool) : Bool :=
  Datum.lt (Datum.plusJahre letzterBetriebstag (if verlaengert then 5 else 3)) pruefTag && festgestellt

theorem leerstand_grenze :
    leerstandErloeschen ⟨2023, 5, 10⟩ ⟨2026, 5, 10⟩ false true = false ∧ leerstandErloeschen ⟨2023, 5, 10⟩ ⟨2026, 5, 11⟩ false true = true ∧
      leerstandErloeschen ⟨2023, 5, 10⟩ ⟨2026, 5, 11⟩ false false = false := by
  decide

theorem leerstand_verlaengert :
    leerstandErloeschen ⟨2021, 5, 10⟩ ⟨2024, 5, 11⟩ true true = false ∧ leerstandErloeschen ⟨2021, 5, 10⟩ ⟨2026, 5, 10⟩ true true = false ∧
      leerstandErloeschen ⟨2021, 5, 10⟩ ⟨2026, 5, 11⟩ true true = true := by
  decide

/-- § 12 Abs 2 und 3: die Einrichtungen sind längstens drei Jahre nach Erlöschen zu beseitigen, einmal um zwei Jahre verlängert, wenn die Behörde verlängert hat. -/
def beseitigungsFristJahre (verlaengert : Bool) : Nat :=
  if verlaengert then 5 else 3

theorem beseitigung_ohne_verlaengerung : beseitigungsFristJahre false = 3 := by
  decide

theorem beseitigung_mit_verlaengerung : beseitigungsFristJahre true = 5 := by
  decide

theorem beseitigung_hoechstens_fuenf (v : Bool) : beseitigungsFristJahre v ≤ 5 := by
  cases v <;> decide

/-! ## Die allgemeinen Sätze an Zahlen -/

/-- Eine rechtzeitig verwirklichte Bewilligung ist auch 2040 nicht erloschen (`erlischt_verwirklicht_nie`), und die Beseitigungsfrist mit Verlängerung bleibt bei höchstens fünf Jahren (`beseitigung_hoechstens_fuenf`). -/
example : bewilligungErlischt ⟨2022, 3, 10⟩ (some ⟨2027, 3, 10⟩) ⟨2040, 1, 1⟩ = .nein ∧
    beseitigungsFristJahre true ≤ 5 :=
  ⟨erlischt_verwirklicht_nie _, beseitigung_hoechstens_fuenf true⟩

end AustrianLawLean.SbgCampG.Begriff
