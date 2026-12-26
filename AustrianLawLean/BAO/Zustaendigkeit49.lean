import AustrianLawLean.BAO.Fristen

/-!
# Abgabenbehörden, Zuständigkeit und doppelte Besteuerung (§§ 48 bis 64 BAO)

Fassung: RIS, geltende Fassung am 26. Dezember 2026, CC BY 4.0. BAO § 48 (`NOR40230785`), § 49 (`NOR40224283`), § 50 (`NOR40217473`), § 51
(`NOR40217487`), § 52 (`NOR40246278`), § 53 (`NOR40217488`), § 54 (`NOR40246279`), § 54a (`NOR40271081`), § 55 (`NOR40217490`), § 56
(`NOR40246283`), § 57 (`NOR40217492`), § 58 (`NOR40217493`), § 59 (`NOR40217494`), § 60 (`NOR40230788`), § 61 (`NOR40274625`, bis
31. Dezember 2025 `NOR40263541`), § 62 (`NOR40224287`), § 63 (`NOR40254845`), § 64 (`NOR40263542`), Gesetzesnummer `10003940`. Die §§ 49 bis 63
gelten in neuer Gestalt seit 1. Jänner 2021 (§ 323 Abs 63); die Grenze von 12,5 Millionen Euro in § 61 Abs 1 Z 1 und 2 seit 1. Jänner 2026
(§ 323 Abs 86).

Zitate:
* **§ 48 Abs 3 Satz 2:** „Im Fall der Z 1 darf der Bescheid frühestens nach Ablauf von 50 Tagen ab dem Tag erlassen werden, der dem Tag folgt,
  an dem der betroffenen Person bzw. der Person, die ihren Fall unterbreitet hat, mitgeteilt worden ist, dass das Verständigungsverfahren
  ergebnislos geendet hat.“
* **§ 52:** „Über einen Zuständigkeitsstreit zwischen Abgabenbehörden des Bundes entscheidet der Bundesminister für Finanzen.“
* **§ 53 Satz 2:** „Langen bei ihnen Anbringen ein, für deren Behandlung sie nicht zuständig sind, haben sie diese ohne unnötigen Aufschub auf
  Gefahr des Einschreiters an die zuständige Stelle weiterzuleiten oder den Einschreiter an diese zu verweisen.“
* **§ 54a Abs 1 Z 1:** „Wenn das Anbringen innerhalb offener Frist beim Finanzamt Österreich eingebracht und an die zuständige Einrichtung der
  Bundesfinanzverwaltung gerichtet ist, gilt es als bei der zuständigen Einrichtung der Bundesfinanzverwaltung als innerhalb offener Frist
  eingebracht.“
* **§ 57 Abs 1:** „Ein Finanzamt kann aus Gründen der Zweckmäßigkeit, insbesondere zur Vereinfachung oder Beschleunigung des Verfahrens, die
  Erhebung einer Abgabe auf das andere Finanzamt mit Bescheid befristet oder unbefristet übertragen, sofern nicht überwiegende Interessen der
  Partei entgegenstehen.“
* **§ 58 Satz 1:** „Die Zuständigkeit des einen Finanzamtes endet in dem Zeitpunkt, in dem das andere Finanzamt von den seine Zuständigkeit
  begründenden Voraussetzungen Kenntnis erlangt.“
* **§ 58 Satz 3:** „Solange er nicht verständigt worden ist, kann er Anbringen an jedes Finanzamt richten.“
* **§ 61 Abs 1 Z 1:** „Abgabepflichtige, die einen Gewerbebetrieb, eine Betriebsstätte oder einen wirtschaftlichen Geschäftsbetrieb unterhalten,
  wenn entweder die beiden zuletzt gemäß Abs. 5 bekannt gegebenen Umsatzerlöse (§ 189a Z 5 des Unternehmensgesetzbuches – UGB, dRGBl.
  S. 219/1897) oder die in den beiden zuletzt abgegebenen Steuererklärungen gemäß § 21 Abs. 4 UStG 1994 erklärten Umsätze gemäß § 1 Abs. 1 Z 1
  UStG 1994 jeweils mehr als 12,5 Millionen Euro überschritten haben.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

VwGH über `ris.py judikatur "BAO §53"`, `"BAO §60"` und `"BAO §61"` abgefragt, je die ersten zehn gelesen.

* **VwGH Ra 2019/13/0111** (`ECLI:AT:VWGH:2021:RA2019130111.L07`): »Nach der ständigen Rechtsprechung des VwGH haben Behörden und VwG ihre
  sachliche und örtliche Zuständigkeit von Amts wegen wahrzunehmen.«
* **VwGH Ro 2026/15/0015** (`ECLI:AT:VWGH:2026:RO2026150015.J04`): »Umstände, die möglicherweise gegen die Zuständigkeit der Abgabenbehörde
  sprechen, aber erst nach Bescheiderlassung bekannt werden, führen nicht dazu, dass die Abgabenbehörde, die die Entscheidung gefällt hat,
  nachträglich unzuständig wird«. Zu §§ 58, 60, 61.
* **VwGH Ra 2025/16/0033** (`ECLI:AT:VWGH:2025:RA2025160033.L01`): Für die Festsetzung nicht vorschriftsmäßig entrichteter Gebühren ist das
  Finanzamt Österreich zuständig (§ 60 Abs 1 iVm § 61 Abs 2 Z 2).

Justiz: OGH-Rechtssätze zu §§ 49, 50 und 52 betreffen Fassungen vor 2021 (RS0049280, RS0053196, RS0114305). Nicht abgefragt: VfGH.

## Spannungen

### Bezugsgröße der Überleitung 2026

**Art:** Wortlaut

Nach § 323 Abs 86 Satz 2 tritt das Finanzamt Österreich mit 1. Jänner 2026 an die Stelle des bisher zuständigen Finanzamtes für
Großbetriebe, ‚sofern‘ der Tatbestand des § 61 Abs 1 Z 1 oder 2 in der neuen Fassung zum 31. Dezember 2025 erfüllt ist. Wer die neue,
höhere Grenze erfüllt, bliebe aber Großbetrieb; der Übergang zum Finanzamt Österreich leuchtet nur bei nicht erfülltem Tatbestand ein.
Das Modell rechnet den Wechsel nicht.

## Befunde

* **Befund:** Die Grunderwerbsteuer, die Gebühren und die Versicherungssteuer bleiben auch bei Großbetrieben beim Finanzamt Österreich
  (`bao_grunderwerbsteuer_immer_faoe`).
* **Befund:** Ein Anbringen für den Großbetrieb, rechtzeitig beim Finanzamt Österreich eingebracht und an die richtige Stelle gerichtet, ist
  rechtzeitig (`bao_anbringen_beim_faoe`).

**Annahmen:** Die zwei letzten Umsätze liegen als Zahlen in Euro vor. ‚Zweckmäßig‘ und ‚überwiegende Interessen‘ sind Eingaben.

## Nicht modelliert

* Die Verordnungen über Sitz und Zollstellen, das ABB-Gesetz, das Zentrale-Services-Recht, die Zuständigkeit der Länder und Gemeinden im
  Einzelnen und die Aufgaben nach dem Abzugsteuerrecht.

## Stellen

@nicht-modelliert p48/abs5: Anordnung des Bundesministers zur Ausgleichung der Besteuerung: Ermessen ohne Kriterien für eine Einzelentscheidung.
@nicht-modelliert p52/t1/satz2: Anmerkung zum aufgehobenen Abs 2, kein Normtext.
@nicht-modelliert p54/abs3: Organwalterschaft: Zurechnung der Organe zur zuständigen Einrichtung.
@nicht-modelliert p54/abs4: Sonstige Befugnisse bleiben unberührt.
@nicht-modelliert p54a/abs2: Barzahlungen: organisatorisch.
@nicht-modelliert p54a/abs4: Mitwirkung an Auskunftsbescheiden: organisatorisch.
@nicht-modelliert p54a/abs5: Mitwirkung an Verständigungsverfahren: organisatorisch.
@nicht-modelliert p54a/abs6: Offenbarung zwischen Ämtern: organisatorisch.
@nicht-modelliert p56/abs2: Leitung der Finanzämter: organisatorisch.
@nicht-modelliert p56/abs3: Bereichsleiter: organisatorisch.
@nicht-modelliert p61/abs5: Bekanntgabe der Umsatzerlöse in der Erklärung: Verfahrenspflicht.
@nicht-modelliert p61/abs6: Informationen der FMA: organisatorisch.
@nicht-modelliert p62/abs1: Wirkungsbereich und Sitz des Zollamtes: organisatorisch.
@nicht-modelliert p62/abs2: Leitung des Zollamtes: organisatorisch.
@nicht-modelliert p62/abs3: Bereichsleiter: organisatorisch.
@nicht-modelliert p62/abs4: Zollstellen: organisatorisch.
@nicht-modelliert p64/abs1: Wirkungsbereich und Sitz der Zentralen Services: organisatorisch.
@nicht-modelliert p64/abs2: Aufgaben der Zentralen Services: organisatorisch, ohne Außenwirkung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 48 bis 64 BAO, VwGH Ro 2026/15/0015 | `bao_grunderwerbsteuer_immer_faoe`, `bao_grossbetrieb_grenze`, `bao_anbringen_beim_faoe`, `bao_fuenfzig_tage`

namespace AustrianLawLean.BAO.Zustaendigkeit49

open AustrianLawLean.AVG.Fristen (Tag Kalender kalender2026)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.BAO.Fristen (Frist rohEnde fristEnde)

/-! ## Doppelte Besteuerung (§ 48) -/

/-- § 48 Abs 1: Darf der Feststellungsbescheid über die strittige Abgabe auf Antrag ergehen?
    @key p48/abs1, p48/abs1/z1, p48/abs1/z2, p48/abs1/s1 -/
def antragsbescheid (antrag streitbeilegungsbeschwerde verstaendigungAndereGrundlage sachverhaltVerwirklicht : Bool) : Bool :=
  antrag && (streitbeilegungsbeschwerde || (verstaendigungAndereGrundlage && sachverhaltVerwirklicht))

/-- § 48 Abs 2: Feststellung der Einigung, abschließenden Entscheidung oder des Schiedsergebnisses von Amts wegen, solange noch kein
    Erkenntnis des Verwaltungsgerichts vorliegt.
    @key p48/abs2, p48/abs2/z1, p48/abs2/z1/satz1, p48/abs2/z1/lita, p48/abs2/z1/litb, p48/abs2/z2, p48/abs2/z3 -/
def ergebnisbescheid (ergebnisVorhanden vwgHatEntschieden : Bool) : Bool := ergebnisVorhanden && !vwgHatEntschieden

/-- § 48 Abs 3 Satz 1: Endedatum feststellen, wenn ein Bescheid nach Abs 1 noch besteht und keiner nach Abs 2 zu erlassen ist.
    @key p48/abs3/satz1, p48/abs3/z1/satz1, p48/abs3/z1/lita, p48/abs3/z1/litb, p48/abs3/z2, p48/abs3/z3,
    @key p48/abs3/s1/satz1 -/
def enddatumBescheid (verfahrenBeendet abs1Besteht abs2ZuErlassen : Bool) : Bool :=
  verfahrenBeendet && abs1Besteht && !abs2ZuErlassen

/-- Ob ein Bescheid schon erlassen werden darf. -/
inductive Zulaessig where
  /-- Ja. -/
  | ja
  /-- Noch nicht. -/
  | nein
  /-- Offen: die Zählung der Tage lässt den Tag offen. -/
  | offen
  deriving DecidableEq, Repr

/-- § 48 Abs 3 Satz 2 und 3: Frühestens nach Ablauf von 50 Tagen ab dem Tag nach der Mitteilung. `antragSchiedsgericht`: Ein Antrag
    auf Schiedsgericht wurde in dieser Frist gestellt, dann erst, wenn sicher ist, dass keines eingesetzt wird.
    @key p48/abs3/s1/satz2, p48/abs3/s1/satz3 -/
def fruehestens (k : Kalender) (mitteilung erlassung : Datum) (antragSchiedsgericht keinSchiedsgerichtSicher : Bool) : Zulaessig :=
  if antragSchiedsgericht then (if keinSchiedsgerichtSicher then .ja else .nein)
  else
    let ende := fristEnde k (.tage 50) mitteilung
    if ende + 1 < erlassung.toTag then .ja else if erlassung.toTag ≤ ende then .nein else .offen

theorem bao_fuenfzig_tage :
    fruehestens kalender2026 ⟨2026, 3, 2⟩ ⟨2026, 4, 21⟩ false false = .nein ∧
    fruehestens kalender2026 ⟨2026, 3, 2⟩ ⟨2026, 4, 22⟩ false false = .offen ∧
    fruehestens kalender2026 ⟨2026, 3, 2⟩ ⟨2026, 4, 23⟩ false false = .ja ∧
    fruehestens kalender2026 ⟨2026, 3, 2⟩ ⟨2026, 6, 1⟩ true false = .nein ∧
    fruehestens kalender2026 ⟨2026, 3, 2⟩ ⟨2026, 3, 3⟩ true true = .ja := by decide

/-- § 48 Abs 4: Aufhebung des Ergebnisbescheids: mitgeteilte mangelnde Unabhängigkeit, oder Kenntnis von unvollständiger
    Ausübung des Besteuerungsrechts innerhalb von sieben Jahren ab der Bekanntgabe.
    @key p48/abs4/satz1, p48/abs4/z2/satz1, p48/abs4/z1, p48/abs4/z2/lita, p48/abs4/z2/litb, p48/abs4/z2/litc, p48/abs4/z2/s1 -/
def aufhebung (unabhaengigkeitVerneint besteuerungsrechtNichtAusgeuebt : Bool) (bekanntgabe kenntnis : Datum) : Bool :=
  unabhaengigkeitVerneint ||
    (besteuerungsrechtNichtAusgeuebt && decide (kenntnis.toTag ≤ rohEnde (.jahre 7) bekanntgabe))

theorem bao_sieben_jahre_aufhebung :
    aufhebung false true ⟨2020, 3, 2⟩ ⟨2027, 3, 2⟩ = true ∧ aufhebung false true ⟨2020, 3, 2⟩ ⟨2027, 3, 3⟩ = false ∧
    aufhebung true false ⟨2000, 1, 1⟩ ⟨2026, 1, 1⟩ = true ∧ aufhebung false false ⟨2026, 1, 1⟩ ⟨2026, 2, 1⟩ = false ∧
    antragsbescheid true true false false = true ∧ antragsbescheid true false true false = false ∧
    antragsbescheid true false true true = true ∧ antragsbescheid false true true true = false ∧
    ergebnisbescheid true false = true ∧ ergebnisbescheid true true = false ∧ ergebnisbescheid false false = false ∧
    enddatumBescheid true true false = true ∧ enddatumBescheid true true true = false ∧
    enddatumBescheid true false false = false := by decide

/-! ## Die Behörden (§§ 49 bis 55, 64) -/

/-- Die Einrichtungen nach § 49. -/
inductive Einrichtung where
  /-- Bundesminister für Finanzen. -/
  | bmf
  /-- Finanzamt Österreich. -/
  | finanzamtOesterreich
  /-- Finanzamt für Großbetriebe. -/
  | finanzamtGrossbetriebe
  /-- Zollamt Österreich. -/
  | zollamt
  /-- Amt für Betrugsbekämpfung. -/
  | betrugsbekaempfung
  /-- Zentrale Services. -/
  | zentraleServices
  /-- Prüfdienst für Lohnabgaben und Beiträge. -/
  | pruefdienst
  deriving DecidableEq, Repr

/-- § 49 Z 1: Abgabenbehörden des Bundes (lit a bis c), im Unterschied zu den anderen Einrichtungen der Bundesfinanzverwaltung.
    § 50 nennt für Länder und Gemeinden die mit der Erhebung betrauten Behörden, §§ 51 und 55 die Zuständigkeit nach Gesetz,
    Staatsvertrag oder Verordnung.
    @key p49/t1/satz1, p49/z1/satz1, p49/z1/lita, p49/z1/litb, p49/z1/litc, p49/z2, p49/z3, p49/z4 -/
def abgabenbehoerdeDesBundes : Einrichtung → Bool
  | .bmf | .finanzamtOesterreich | .finanzamtGrossbetriebe | .zollamt => true
  | .betrugsbekaempfung | .zentraleServices | .pruefdienst => false

/-- § 50 und § 51: Welche Behörde eines Landes oder einer Gemeinde ist Abgabenbehörde, und woraus folgt die Zuständigkeit: nur aus
    dem festgelegten Aufgabenbereich.
    @key p50, p51, p55 -/
def zustaendigKraftAufgabe (aufgabeFestgelegt : Bool) : Bool := aufgabeFestgelegt

/-- § 52: Wer entscheidet den Streit? Nur zwischen Abgabenbehörden des Bundes sagt es das Gesetz.
    @key p52/t1/satz1 -/
def streitEntscheidet (beideBehoerdenDesBundes : Bool) : Option Einrichtung :=
  if beideBehoerdenDesBundes then some .bmf else none

/-- § 53 Satz 1 und 2: Was tut die unzuständige Behörde mit einem Anbringen? `ja`: sie muss weiterleiten oder verweisen. Die
    Zuständigkeit nimmt sie von Amts wegen wahr.
    @key p53/t1/satz1, p53/t1/satz2 -/
def pflichtWeiterleitenOderVerweisen (zustaendig : Bool) : Bool := !zustaendig

/-- § 54 Abs 1: Aufsicht, Beistand und Beweissicherung darf jede Abgabenbehörde des Bundes.
    @key p54/abs1/satz1, p54/abs1/s1, p54/abs1/z1, p54/abs1/z2, p54/abs1/z3 -/
def darfAufsichtsmassnahme (e : Einrichtung) : Bool := abgabenbehoerdeDesBundes e

/-- § 54 Abs 2: Bei Gefahr im Verzug auch fremde Amtshandlungen (dann unverzüglich informieren).
    @key p54/abs2, p54/abs2/z1, p54/abs2/z2, p54/abs2/z3, p54/abs2/s1 -/
def darfFremdeAmtshandlung (e : Einrichtung) (zustaendig gefahrImVerzug : Bool) : Bool :=
  abgabenbehoerdeDesBundes e && (zustaendig || gefahrImVerzug)

/-- § 54a Abs 1: Gilt ein Anbringen beim Finanzamt Österreich als rechtzeitig beim zuständigen Amt? `ziel`: die Einrichtung, für die
    es bestimmt ist. `none`: § 54a sagt dazu nichts (eine andere Regel, etwa § 53, gilt).
    @key p54a/abs1, p54a/abs1/z1 -/
def alsRechtzeitigBeimZielAmt (ziel : Einrichtung) (schriftlich beimFaoeInOffenerFrist anZielGerichtet : Bool) : Option Bool :=
  match ziel with
  | .finanzamtGrossbetriebe | .zollamt | .betrugsbekaempfung =>
      if schriftlich && beimFaoeInOffenerFrist && anZielGerichtet then some true else none
  | _ => none

/-- § 54a Abs 1 Z 2 und 3: Das Finanzamt Österreich digitalisiert und gibt weiter.
    @key p54a/abs1/z2, p54a/abs1/z3 -/
def faoeGibtWeiter (einlaufBeiGrossbetriebeOderAbbOderFaoe : Bool) : Bool := einlaufBeiGrossbetriebeOderAbbOderFaoe

theorem bao_anbringen_beim_faoe :
    alsRechtzeitigBeimZielAmt .finanzamtGrossbetriebe true true true = some true ∧
    alsRechtzeitigBeimZielAmt .zollamt true true true = some true ∧
    alsRechtzeitigBeimZielAmt .betrugsbekaempfung true true true = some true ∧
    alsRechtzeitigBeimZielAmt .finanzamtOesterreich true true true = none ∧
    alsRechtzeitigBeimZielAmt .finanzamtGrossbetriebe false true true = none ∧
    alsRechtzeitigBeimZielAmt .finanzamtGrossbetriebe true false true = none ∧
    alsRechtzeitigBeimZielAmt .finanzamtGrossbetriebe true true false = none ∧
    faoeGibtWeiter true = true ∧ faoeGibtWeiter false = false := by decide

theorem bao_behoerden :
    abgabenbehoerdeDesBundes .zollamt = true ∧ abgabenbehoerdeDesBundes .bmf = true ∧
    abgabenbehoerdeDesBundes .betrugsbekaempfung = false ∧ abgabenbehoerdeDesBundes .pruefdienst = false ∧
    abgabenbehoerdeDesBundes .zentraleServices = false ∧ darfAufsichtsmassnahme .finanzamtOesterreich = true ∧
    darfFremdeAmtshandlung .finanzamtOesterreich false true = true ∧
    darfFremdeAmtshandlung .finanzamtOesterreich false false = false ∧
    darfFremdeAmtshandlung .pruefdienst false true = false ∧ streitEntscheidet true = some .bmf ∧
    streitEntscheidet false = none ∧ pflichtWeiterleitenOderVerweisen false = true ∧
    pflichtWeiterleitenOderVerweisen true = false ∧ zustaendigKraftAufgabe false = false ∧
    zustaendigKraftAufgabe true = true := by decide

/-! ## Die Finanzämter: Übertragung und Übergang (§§ 56 bis 59) -/

/-- § 56 Abs 1 Satz 1: Beide Finanzämter wirken im ganzen Bundesgebiet, eine örtliche Zuständigkeit gibt es daher nicht.
    @key p56/abs1 -/
def oertlichBeschraenkt (_e : Einrichtung) : Bool := false

/-- § 57 Abs 1: Darf das Finanzamt übertragen (kann)? `ueberwiegendeInteressen`: überwiegende Interessen der Partei stehen entgegen.
    @key p57/abs1 -/
def darfUebertragen (zweckmaessig ueberwiegendeInteressen : Bool) : Bool := zweckmaessig && !ueberwiegendeInteressen

/-- § 57 Abs 2: Die Übertragung auf Antrag ist möglich, wenn das andere Amt wahrscheinlich später zuständig wird.
    @key p57/abs2 -/
def aufAntragUebertragbar (antrag wahrscheinlichSpaeter : Bool) : Bool := antrag && wahrscheinlichSpaeter

/-- Welches Finanzamt am Tag zuständig ist: das bisherige, das andere oder keines von beiden bekannt. -/
inductive Amtswechsel where
  /-- Noch das bisherige. -/
  | bisheriges
  /-- Schon das andere. -/
  | anderes
  deriving DecidableEq, Repr

/-- § 57 Abs 3 und § 58 Satz 1: Bei Übertragung geht die Zuständigkeit mit der Bekanntgabe des Bescheids über (§ 58 gilt nicht),
    sonst mit der Kenntnis des anderen Amtes von den Voraussetzungen.
    @key p57/abs3, p58/t1/satz1 -/
def zustaendigAm (uebertragung : Bool) (bekanntgabe kenntnis tag : Tag) : Amtswechsel :=
  if (if uebertragung then bekanntgabe else kenntnis) ≤ tag then .anderes else .bisheriges

/-- § 58 Satz 2 und 3: An welches Finanzamt darf der Abgabepflichtige Anbringen richten? `true`: an jedes.
    @key p58/t1/satz2, p58/t1/satz3 -/
def anJedesFinanzamt (uebergang verstaendigt : Bool) : Bool := uebergang && !verstaendigt

/-- § 59: Im Beschwerdeverfahren über eigene Bescheide bleibt das bisherige Finanzamt zuständig.
    @key p59 -/
def zustaendigImBeschwerdeverfahren (eigenerBescheid : Bool) (nachWechsel : Amtswechsel) : Amtswechsel :=
  if eigenerBescheid then .bisheriges else nachWechsel

theorem bao_uebertragung :
    darfUebertragen true false = true ∧ darfUebertragen true true = false ∧ darfUebertragen false false = false ∧
    aufAntragUebertragbar true true = true ∧ aufAntragUebertragbar true false = false ∧ aufAntragUebertragbar false true = false ∧
    zustaendigAm true 100 50 99 = .bisheriges ∧ zustaendigAm true 100 50 100 = .anderes ∧
    zustaendigAm false 100 50 49 = .bisheriges ∧ zustaendigAm false 100 50 50 = .anderes ∧
    anJedesFinanzamt true false = true ∧ anJedesFinanzamt true true = false ∧ anJedesFinanzamt false false = false ∧
    zustaendigImBeschwerdeverfahren true .anderes = .bisheriges ∧ zustaendigImBeschwerdeverfahren false .anderes = .anderes ∧
    oertlichBeschraenkt .finanzamtOesterreich = false := by decide

/-! ## Wer ist Großbetrieb (§ 61 Abs 1) -/

/-- Die Merkmale eines Abgabepflichtigen nach § 61 Abs 1; Beträge in Euro. -/
structure Pflichtiger where
  /-- Unterhält einen Gewerbebetrieb, eine Betriebsstätte oder einen wirtschaftlichen Geschäftsbetrieb (Z 1). -/
  betrieb : Bool
  /-- Die beiden zuletzt bekannt gegebenen Umsatzerlöse (Z 1). -/
  erloese1 : Nat
  erloese2 : Nat
  /-- Die in den beiden letzten Umsatzsteuererklärungen erklärten Umsätze (Z 1 und 2). -/
  umsatz1 : Nat
  umsatz2 : Nat
  /-- War zuvor Großbetrieb, und ein Fall der Z 1 lit a bis d liegt vor. -/
  insolvenzfall : Bool
  /-- Körperschaft des öffentlichen Rechts (Z 2). -/
  koerperschaftOeffentlich : Bool
  /-- Z 3 (multinationale Gruppe), 4 (Nationalbank), 5 (Finanzaufsicht), 6 (Privatstiftung), 7 (Stiftung/Fonds), 8 (gemeinnützige
      Bauvereinigung). -/
  multinational : Bool
  nationalbank : Bool
  beaufsichtigt : Bool
  privatstiftung : Bool
  stiftungOderFonds : Bool
  gemeinnuetzigeBauvereinigung : Bool
  /-- Teil einer Unternehmensgruppe (§ 9 KStG), deren Träger oder Mitglied nach Z 1 bis 3, 5 bis 8 oder 10 zählt oder den Sitz im
      Ausland hat (Z 9). -/
  gruppeMitGrossem : Bool
  /-- Teil einer Organschaft, deren Organträger oder Organ nach Z 1 bis 3 oder 5 bis 9 zählt (Z 10). -/
  organschaftMitGrossem : Bool
  /-- Begleitende Kontrolle rechtskräftig festgestellt (Z 11). -/
  begleitendeKontrolle : Bool
  /-- Geschäftseinheit, Joint Venture oder dessen Einheit nach dem MinBestG (Z 12). -/
  mindestbesteuerung : Bool
  deriving DecidableEq, Repr

/-- § 61 Abs 1 Z 1 und 2: die Grenze in Euro nach dem Stichtag: bis 2025 10 Millionen, ab 2026 12,5 Millionen. -/
def grenzeGrossbetrieb (tag : Datum) : Nat := if Datum.lt tag ⟨2026, 1, 1⟩ then 10000000 else 12500000

/-- Beide Werte jeweils mehr als die Grenze. -/
def beideUeber (g a b : Nat) : Bool := decide (g < a) && decide (g < b)

/-- § 61 Abs 1 Z 1: Betrieb und entweder die Umsatzerlöse oder die erklärten Umsätze beide über der Grenze; in den Insolvenzfällen
    bleibt ein Unterschreiten unbeachtlich.
    @key p61/abs1/z1, p61/abs1/z1/lita, p61/abs1/z1/litb, p61/abs1/z1/litc, p61/abs1/z1/litd -/
def umsatzmerkmal (tag : Datum) (p : Pflichtiger) : Bool :=
  p.betrieb && (beideUeber (grenzeGrossbetrieb tag) p.erloese1 p.erloese2 || beideUeber (grenzeGrossbetrieb tag) p.umsatz1 p.umsatz2 ||
    p.insolvenzfall)

/-- § 61 Abs 1 Z 2: Körperschaft öffentlichen Rechts mit beiden erklärten Umsätzen über der Grenze (samt Betrieben gewerblicher Art).
    @key p61/abs1/z2 -/
def oeffentlichesMerkmal (tag : Datum) (p : Pflichtiger) : Bool :=
  p.koerperschaftOeffentlich && beideUeber (grenzeGrossbetrieb tag) p.umsatz1 p.umsatz2

/-- § 61 Abs 1: Gehört der Pflichtige zum Finanzamt für Großbetriebe?
    @key p61/abs1/satz1, p61/abs1/z3, p61/abs1/z4, p61/abs1/z5, p61/abs1/z6, p61/abs1/z7, p61/abs1/z8, p61/abs1/z9, p61/abs1/z9/lita,
    @key p61/abs1/z9/litb, p61/abs1/z10, p61/abs1/z11, p61/abs1/z12, p61/abs1, -/
def grossbetrieb (tag : Datum) (p : Pflichtiger) : Bool :=
  umsatzmerkmal tag p || oeffentlichesMerkmal tag p || p.multinational || p.nationalbank || p.beaufsichtigt || p.privatstiftung ||
    p.stiftungOderFonds || p.gemeinnuetzigeBauvereinigung || p.gruppeMitGrossem || p.organschaftMitGrossem || p.begleitendeKontrolle ||
    p.mindestbesteuerung

/-- Ein kleiner Betrieb ohne jedes Merkmal. -/
def musterPflichtiger : Pflichtiger :=
  ⟨true, 0, 0, 0, 0, false, false, false, false, false, false, false, false, false, false, false, false⟩

/-- Beispiel: eine Körperschaft öffentlichen Rechts ohne Betrieb mit großen Umsätzen. -/
def musterKoerperschaft : Pflichtiger :=
  { musterPflichtiger with betrieb := false, koerperschaftOeffentlich := true, umsatz1 := 20000000, umsatz2 := 20000000 }

theorem bao_grossbetrieb_grenze :
    grossbetrieb ⟨2026, 1, 1⟩ { musterPflichtiger with umsatz1 := 12500000, umsatz2 := 13000000 } = false ∧
    grossbetrieb ⟨2026, 1, 1⟩ { musterPflichtiger with umsatz1 := 12500001, umsatz2 := 12500001 } = true ∧
    grossbetrieb ⟨2025, 12, 31⟩ { musterPflichtiger with umsatz1 := 10000001, umsatz2 := 10000001 } = true ∧
    grossbetrieb ⟨2025, 12, 31⟩ { musterPflichtiger with umsatz1 := 10000000, umsatz2 := 10000001 } = false ∧
    grossbetrieb ⟨2026, 1, 1⟩ { musterPflichtiger with umsatz1 := 10000001, umsatz2 := 10000001 } = false ∧
    grossbetrieb ⟨2026, 1, 1⟩ { musterPflichtiger with erloese1 := 20000000, erloese2 := 20000000 } = true ∧
    grossbetrieb ⟨2026, 1, 1⟩ { musterPflichtiger with erloese1 := 20000000, umsatz2 := 20000000 } = false ∧
    grossbetrieb ⟨2026, 1, 1⟩ { musterPflichtiger with insolvenzfall := true } = true ∧
    grossbetrieb ⟨2026, 1, 1⟩ { musterPflichtiger with betrieb := false, umsatz1 := 20000000, umsatz2 := 20000000 } = false ∧
    grossbetrieb ⟨2026, 1, 1⟩ musterKoerperschaft = true ∧
    grossbetrieb ⟨2026, 1, 1⟩ { musterPflichtiger with umsatz1 := 12500001, umsatz2 := 12500000 } = false ∧
    grossbetrieb ⟨2026, 1, 1⟩ musterPflichtiger = false := by decide

theorem bao_grossbetrieb_merkmale :
    grossbetrieb ⟨2026, 1, 1⟩ { musterPflichtiger with multinational := true } = true ∧
    grossbetrieb ⟨2026, 1, 1⟩ { musterPflichtiger with nationalbank := true } = true ∧
    grossbetrieb ⟨2026, 1, 1⟩ { musterPflichtiger with beaufsichtigt := true } = true ∧
    grossbetrieb ⟨2026, 1, 1⟩ { musterPflichtiger with privatstiftung := true } = true ∧
    grossbetrieb ⟨2026, 1, 1⟩ { musterPflichtiger with stiftungOderFonds := true } = true ∧
    grossbetrieb ⟨2026, 1, 1⟩ { musterPflichtiger with gemeinnuetzigeBauvereinigung := true } = true ∧
    grossbetrieb ⟨2026, 1, 1⟩ { musterPflichtiger with gruppeMitGrossem := true } = true ∧
    grossbetrieb ⟨2026, 1, 1⟩ { musterPflichtiger with organschaftMitGrossem := true } = true ∧
    grossbetrieb ⟨2026, 1, 1⟩ { musterPflichtiger with begleitendeKontrolle := true } = true ∧
    grossbetrieb ⟨2026, 1, 1⟩ { musterPflichtiger with mindestbesteuerung := true } = true := by decide

/-! ## Welches Amt erhebt (§§ 60 bis 63) -/

/-- Grobe Art der Abgabe oder Aufgabe. -/
inductive Abgabe where
  /-- Bundesabgabe ohne Ausnahme (etwa Einkommen-, Körperschaft-, Umsatzsteuer, Arbeitnehmerveranlagung, Normverbrauchsabgabe). -/
  | allgemein
  /-- Ausgenommen nach § 61 Abs 2 Z 2 bis 15 (Gebühren, Grunderwerbsteuer, Versicherungssteuer, Glücksspielabgaben usw.). -/
  | ausgenommen
  /-- Jedenfalls Finanzamt Österreich (§ 60 Abs 2). -/
  | faoeJedenfalls
  /-- Jedenfalls Finanzamt für Großbetriebe (§ 61 Abs 4, etwa völkerrechtliche Rückzahlung). -/
  | grossbetriebeJedenfalls
  /-- Zoll, Verbrauchsteuern, Kraftfahrzeugsteuer für ausländische Fahrzeuge im Grenzverkehr und die übrigen Zollamtsaufgaben. -/
  | zoll
  /-- Altlastenbeitrag. -/
  | altlasten
  deriving DecidableEq, Repr

/-- § 63 Abs 1: Die Aufgaben des Zollamts stehen in Z 1 bis 11.
    @key p63/abs1/satz1, p63/abs1/z1, p63/abs1/z2, p63/abs1/z3, p63/abs1/z4, p63/abs1/z5, p63/abs1/z6, p63/abs1/z7, p63/abs1/z8, p63/abs1/z9,
    @key p63/abs1/z10, p63/abs1/z11 -/
def zollamtAufgabe : Abgabe → Bool
  | .zoll | .altlasten => true
  | _ => false

/-- § 63 Abs 2: Jungholz und Mittelberg gehören außer beim Altlastenbeitrag nicht zum Zollamt Österreich.
    @key p63/abs2 -/
def imZollgebiet (jungholzOderMittelberg : Bool) (a : Abgabe) : Bool := !jungholzOderMittelberg || a = .altlasten

/-- § 60, § 61 Abs 2 bis 4 und § 63: Welches Amt ist zuständig? `none`: keines der drei (Jungholz/Mittelberg beim Zoll, § 63 Abs 2
    sagt nicht, wer dann). Eine Abgabe, die das Zollamt erhebt, ist nach § 61 Abs 2 Z 1 auch beim Großbetrieb ausgenommen.
    @key p60/abs1/satz1, p60/abs2/satz1, p60/abs2/z5/satz1, p60/abs2/z5/s1, p61/abs2/satz1, p61/abs2/satz2,
    @key p61/abs2/s1, p61/abs3/satz1, p61/abs4/satz1, p61/abs4/z7/satz1, p61/abs4/z7/s1
    @key p60/abs1/z1, p60/abs1/z2, p60/abs2/z1, p60/abs2/z1/lita, p60/abs2/z1/litb, p60/abs2/z1/litc, p60/abs2/z2, p60/abs2/z3,
    @key p60/abs2/z4, p60/abs2/z5, p60/abs2/z5/lita, p60/abs2/z5/litb, p60/abs2/z6, p61/abs2, p61/abs2/z1, p61/abs2/z2, p61/abs2/z3,
    @key p61/abs2/z4, p61/abs2/z5, p61/abs2/z6, p61/abs2/z7, p61/abs2/z8, p61/abs2/z9, p61/abs2/z10, p61/abs2/z11, p61/abs2/z12,
    @key p61/abs2/z13, p61/abs2/z14, p61/abs2/z15, p61/abs3, p61/abs3/z1, p61/abs3/z2, p61/abs4, p61/abs4/z1, p61/abs4/z2, p61/abs4/z3,
    @key p61/abs4/z4, p61/abs4/z5, p61/abs4/z7, p61/abs4/z7/lita, p61/abs4/z7/litb,  p60/abs1 -/
def amt (tag : Datum) (p : Pflichtiger) (jungholzOderMittelberg : Bool) : Abgabe → Option Einrichtung
  | .zoll => if imZollgebiet jungholzOderMittelberg .zoll then some .zollamt else none
  | .altlasten => some .zollamt
  | .ausgenommen => some .finanzamtOesterreich
  | .faoeJedenfalls => some .finanzamtOesterreich
  | .grossbetriebeJedenfalls => some .finanzamtGrossbetriebe
  | .allgemein => some (if grossbetrieb tag p then .finanzamtGrossbetriebe else .finanzamtOesterreich)

/-- Beispiel: ein großer Betrieb. -/
def musterGrossbetrieb : Pflichtiger := { musterPflichtiger with umsatz1 := 20000000, umsatz2 := 20000000 }

theorem bao_grunderwerbsteuer_immer_faoe :
    amt ⟨2026, 3, 1⟩ musterGrossbetrieb false .ausgenommen = some .finanzamtOesterreich ∧
    amt ⟨2026, 3, 1⟩ musterGrossbetrieb false .allgemein = some .finanzamtGrossbetriebe ∧
    amt ⟨2026, 3, 1⟩ musterPflichtiger false .allgemein = some .finanzamtOesterreich ∧
    amt ⟨2026, 3, 1⟩ musterGrossbetrieb false .faoeJedenfalls = some .finanzamtOesterreich ∧
    amt ⟨2026, 3, 1⟩ musterPflichtiger false .grossbetriebeJedenfalls = some .finanzamtGrossbetriebe ∧
    amt ⟨2026, 3, 1⟩ { musterPflichtiger with multinational := true } false .allgemein = some .finanzamtGrossbetriebe := by decide

theorem bao_zollamt :
    amt ⟨2026, 3, 1⟩ musterGrossbetrieb false .zoll = some .zollamt ∧ amt ⟨2026, 3, 1⟩ musterPflichtiger true .zoll = none ∧
    amt ⟨2026, 3, 1⟩ musterPflichtiger true .altlasten = some .zollamt ∧ zollamtAufgabe .zoll = true ∧
    zollamtAufgabe .altlasten = true ∧ zollamtAufgabe .allgemein = false ∧ imZollgebiet false .zoll = true ∧ imZollgebiet true .zoll = false ∧
    imZollgebiet true .altlasten = true ∧ imZollgebiet true .allgemein = false := by decide

/-- § 61 Abs 7: Änderungen in der Liste der Bauvereinigungen sind innerhalb einer Woche zu übermitteln. Ist die Übermittlung
    rechtzeitig?
    @key p61/abs7 -/
def bauvereinigungsMeldungRechtzeitig (k : Kalender) (aenderung uebermittlung : Datum) : Bool :=
  decide (uebermittlung.toTag ≤ fristEnde k (.wochen 1) aenderung)

theorem bao_bauvereinigung_woche :
    bauvereinigungsMeldungRechtzeitig kalender2026 ⟨2026, 3, 2⟩ ⟨2026, 3, 9⟩ = true ∧
    bauvereinigungsMeldungRechtzeitig kalender2026 ⟨2026, 3, 2⟩ ⟨2026, 3, 10⟩ = false := by decide

end AustrianLawLean.BAO.Zustaendigkeit49
