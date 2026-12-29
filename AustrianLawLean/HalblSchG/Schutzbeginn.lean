import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.GrundverkehrFrist
import AustrianLawLean.Grundlagen.Wertung

/-!
# Halbleiterschutz: Schutzbeginn und Höchstdauer (§ 8 Halbleiterschutzgesetz)

Das Halbleiterschutzgesetz, BGBl. Nr. 372/1988 (Gesetzesnummer 10002876; im RIS „HlSchG“). Fassung: RIS, § 8 in der
Fassung ab 1. Oktober 1988 (`NOR12034555`); der Wortlaut ist seither nicht geändert.

Zitat:
* **§ 8 Abs 1 HalblSchG:** „Der Schutz entsteht mit dem Tag der erstmaligen nicht nur vertraulichen geschäftlichen Verwertung
  der Topographie, sofern diese innerhalb von zwei Jahren beim Patentamt angemeldet wird oder mit dem Tag der Anmeldung beim
  Patentamt, wenn die Topographie zuvor noch nicht oder nur vertraulich geschäftlich verwertet worden ist.“
* **§ 8 Abs 2 HalblSchG:** „Der Schutz endet spätestens mit Ablauf des zehnten Kalenderjahres nach dem Jahr des Schutzbeginnes.“

Lesarten (nicht im Wortlaut entschieden):
* **„innerhalb von zwei Jahren“.** Letzter zulässiger Tag der Anmeldung: der Tag, der zwei Jahre nach der Verwertung liegt
  (`plusJahre`), mit der Verschiebung der Regel `Fristfunktion`. Ob der Tag der Verwertung mitzählt, ist mit `plusJahre`
  als Lesart festgelegt: die Verwertung am 3. Mai 2020 erlaubt die Anmeldung bis 3. Mai 2022.
* **Lücke zwischen den Sätzen.** Wurde die Topographie nicht nur vertraulich verwertet und ist die Zwei-Jahres-Frist
  versäumt, sagt § 8 Abs 1 nichts: Der Anmeldetag gilt nur, wenn die Topographie zuvor *noch nicht oder nur vertraulich*
  verwertet worden ist. Das Ergebnis ist deshalb `keinSchutz`, nie der Anmeldetag (`keinRueckfallAufAnmeldung`). Der Satz „sofern …
  angemeldet wird“ nennt die Bedingung: Fehlt sie, entsteht der Schutz aus dieser Verwertung nicht (Nichtigkeit nach § 13 Abs 1 Z 2).
* **„endet spätestens“.** Die Höchstdauer nach § 8 Abs 2 ist eine Obergrenze: andere Gründe (Erlöschen, Nichtigerklärung)
  können früher enden. `spaetestensEnde` ist nur die Höchstdauer; das letzte Schutzjahr ist die Lesart ‚Ablauf am
  31. Dezember des zehnten Jahres‘.
* **Frühjahr 2020.** Ob die Zwei-Jahres-Frist im Frühjahr 2020 gehemmt oder verlängert war, ist nicht geprüft (COVID-19-Gesetze für
  Verfahren vor Behörden ab 22. März; eine eigene Verordnung des Patentamts wurde nicht gelesen). Aus Vorsicht gilt: Berührt die
  Frist die Zeit vom 16. März bis 30. April 2020, sagt das Modell bis 46 Tage nach dem rechnerischen Ende `offen` statt `keinSchutz`.
* **Anmeldung vor der Verwertung.** Liegt der Anmeldetag vor der Verwertung, gilt der Anmeldetag (das Gesetz sagt „zuvor“).

Rechtsprechung: Abfragen am 29. Dezember 2026 (Rechtssätze und Entscheidungstexte): `judikatur "HlSchG § 8" --gericht Justiz`,
`"Halbleiterschutzgesetz" --gericht Justiz`, `"HlSchG § 8" --entscheidungstexte --gericht Justiz`: je 0 Treffer; im Index ist für
dieses Gesetz kein Rechtssatz eingetragen (Vwgh, Lvwg, Vfgh ebenso ohne Treffer). Zu § 8 gibt es also keine Rechtsprechung im Index.

## Geltungsbeginn

Stichtag ist der 1. Oktober 1988 (`inkrafttreten`; § 8 in der Fassung `NOR12034555`, RIS-Kopf). Nach § 27 Abs 1 HlSchG tritt das Gesetz
‚mit dem Beginn des dritten auf seine Kundmachung folgenden Monates in Kraft‘; das Datum 1. 10. 1988 ist aus dem RIS-Kopf von § 8 gelesen,
nicht aus § 27. § 26b (Übergangsbestimmungen) betrifft § 9 Abs 3, § 14, § 17 und das Patentgesetz, nicht § 8. Liegt die Anmeldung oder
die Verwertung vor dem Stichtag, gibt `beginn` `nichtGeregelt`: ob ein Vorgang davor nach dem Gesetz zu behandeln ist, sagt der Text nicht
(Lesart, offen).

## Befunde

* Wird die Topographie öffentlich verwertet und innerhalb von zwei Jahren angemeldet, beginnt der Schutz mit der Verwertung
  (`beginn_mit_verwertung`), nicht mit der Anmeldung.
* Ist nach einer öffentlichen Verwertung die Zwei-Jahres-Frist versäumt, gibt es nie einen Schutzbeginn am Anmeldetag
  (`keinRueckfallAufAnmeldung`): das Modell sagt `keinSchutz`, weil die Bedingung „sofern … angemeldet wird“ fehlt, außer die
  Frist berührt das Frühjahr 2020 (dann bis zum verlängerten Ende `offen`).
* Der Schutz endet spätestens am 31. Dezember des zehnten Kalenderjahres nach dem Schutzbeginn (`spaetestensEnde_jahr`).
  Ein Schutzbeginn am 31. Dezember 2020 und einer am 1. Jänner 2021 enden verschieden (Beispiele).

## Nicht modelliert

* **§ 8 Abs 3 (Geltendmachung erst nach Eintragung im Halbleiterschutzregister):** die Eintragung ist ein Verwaltungsakt
  (§ 10); das Modell rechnet nur den Schutzbeginn.
* **Gegenstand der Verwertung (Topographie, Halbleitererzeugnis):** die Eingabe `Verwertung` setzt voraus, dass die
  Verwertung der Topographie gilt, ohne den Begriff der Topographie (§ 1 und § 2 HalblSchG) zu prüfen.
* **Erlöschen des Anspruchs (§ 4: ‚fünfzehn Jahre nach dem Tag der ersten Aufzeichnung‘, wenn weder verwertet noch angemeldet),
  Nichtigerklärung (§ 13, mit Wirkung auf den Schutzbeginn nach § 13 Abs 2), Aberkennung (§ 14):** nicht gerechnet.
* **Wiedereinsetzung in den vorigen Stand und Verfahrensrecht:** nicht gelesen, nicht gerechnet.
* **Verwertung im Ausland oder vor dem 1. Oktober 1988:** nicht im Wortlaut ausdrücklich geregelt; nicht gerechnet.
Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 8 HlSchG (Schutzbeginn, Höchstdauer) | `keinRueckfallAufAnmeldung`, `spaetestensEnde_jahr`

namespace AustrianLawLean.HalblSchG.Schutzbeginn

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (Fristfunktion Ende Fristkalender argKalender)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Die erstmalige Verwertung der Topographie: keine, nur vertraulich, oder nicht nur vertraulich am Tag `tag` (§ 8 Abs 1). -/
inductive Verwertung where
  | keine
  | vertraulich
  | oeffentlich (tag : Datum)
  deriving DecidableEq, Repr

/-- Der Schutzbeginn nach § 8 Abs 1 und das Ergebnis, wenn der Text schweigt, die Bedingung fehlt oder die Frage offen ist. -/
inductive Schutzanfang where
  /-- § 8 Abs 1 erster Teil: der Tag der Verwertung. -/
  | mitVerwertung (tag : Datum)
  /-- § 8 Abs 1 zweiter Teil: der Tag der Anmeldung (keine oder nur vertrauliche Verwertung vor der Anmeldung). -/
  | mitAnmeldung (tag : Datum)
  /-- Die Anmeldung liegt nach der Zwei-Jahres-Frist, nach einer öffentlichen Verwertung vor der Anmeldung: der Schutz entsteht nicht
      (§ 8 Abs 1: „sofern … angemeldet wird“, Nichtigkeit nach § 13 Abs 1 Z 2). -/
  | keinSchutz
  /-- Vor dem Stichtag 1. Oktober 1988: der Text sagt nichts. -/
  | nichtGeregelt
  /-- Ob die Zwei-Jahres-Frist gewahrt ist, ist offen (Verschiebungsregel oder Frühjahr 2020). -/
  | offen
  deriving DecidableEq, Repr

/-- Stichtag der Fassung: § 8 gilt seit dem 1. Oktober 1988 (`NOR12034555`). Davor wird nichts gerechnet. -/
def inkrafttreten : Datum := ⟨1988, 10, 1⟩

/-- Berührt die Frist die Zeit vom 16. März bis 30. April 2020? Vorsichtige Lesart, siehe Kopf. -/
def beruehrtFruehjahr2020 (ereignis ende : Datum) : Bool :=
  Datum.le ereignis ⟨2020, 4, 30⟩ && Datum.le ⟨2020, 3, 16⟩ ende

/-- Der Schutzbeginn für die Anmeldung `anmeldung` nach der Regel `f` für die Zwei-Jahres-Frist im Kalender `kal`. -/
def beginn (f : Fristfunktion) (kal : Fristkalender) (v : Verwertung) (anmeldung : Datum) : Schutzanfang :=
  if anmeldung.toTag < inkrafttreten.toTag then .nichtGeregelt else
  match v with
  | .keine => .mitAnmeldung anmeldung
  | .vertraulich => .mitAnmeldung anmeldung
  | .oeffentlich t =>
    if t.toTag < inkrafttreten.toTag then .nichtGeregelt
    else if anmeldung.toTag < t.toTag then .mitAnmeldung anmeldung
    else match AustrianLawLean.Grundlagen.GrundverkehrFrist.offenBis ((f.ende kal (t.plusJahre 2).toTag).rechtzeitig anmeldung.toTag)
        (beruehrtFruehjahr2020 t (t.plusJahre 2))
        (AustrianLawLean.Grundlagen.GrundverkehrFrist.endeAvgOderArt5 (Datum.plusTage (t.plusJahre 2) 46)) anmeldung with
      | .ja => .mitVerwertung t
      | .nein => .keinSchutz
      | .offen => .offen

/-- Die Höchstdauer nach § 8 Abs 2: der 31. Dezember des zehnten Kalenderjahres nach dem Jahr des Schutzbeginns (Lesart, siehe Kopf). -/
def spaetestensEnde (schutzbeginn : Datum) : Datum := ⟨schutzbeginn.jahr + 10, 12, 31⟩

/-! ## Sätze -/

/-- Vor dem Inkrafttreten (1. Oktober 1988) wird nichts gerechnet: Eine Verwertung vor diesem Tag gibt `nichtGeregelt`, auch bei einer Anmeldung am Inkrafttreten. -/
example : beginn (.handlung .keine) argKalender (.oeffentlich ⟨1988, 9, 30⟩) ⟨1988, 10, 1⟩ = .nichtGeregelt := by decide

/-- Die Höchstdauer hängt nur am Jahr des Schutzbeginns: sie endet im zehnten Jahr danach, am 31. Dezember. -/
theorem spaetestensEnde_jahr (b : Datum) : (spaetestensEnde b).jahr = b.jahr + 10 := rfl

/-- Ohne Rückfall auf die Anmeldung: Nach öffentlicher Verwertung und versäumter Zwei-Jahres-Frist gilt nie der Anmeldetag, sondern
    `keinSchutz`, sobald die Frist sicher abgelaufen ist (`rechtzeitig = nein`), sie die Zeit vom 16. März bis 30. April 2020
    nicht berührt und die Verwertung vor der Anmeldung liegt. -/
theorem keinRueckfallAufAnmeldung (f : Fristfunktion) (kal : Fristkalender) (t a : Datum)
    (hink : inkrafttreten.toTag ≤ t.toTag) (hvor : t.toTag ≤ a.toTag)
    (h20 : beruehrtFruehjahr2020 t (t.plusJahre 2) = false)
    (hfrist : (f.ende kal (t.plusJahre 2).toTag).rechtzeitig a.toTag = .nein) :
    beginn f kal (.oeffentlich t) a = .keinSchutz := by
  unfold beginn
  have h1 : ¬ a.toTag < inkrafttreten.toTag := Nat.not_lt.mpr (Nat.le_trans hink hvor)
  have h2 : ¬ t.toTag < inkrafttreten.toTag := Nat.not_lt.mpr hink
  have h3 : ¬ a.toTag < t.toTag := Nat.not_lt.mpr hvor
  simp [h1, h2, h3, h20, hfrist, AustrianLawLean.Grundlagen.GrundverkehrFrist.offenBis]

/-- Wird die Verwertung vor der Anmeldung innerhalb der Frist angemeldet, beginnt der Schutz mit der Verwertung. -/
theorem beginn_mit_verwertung (f : Fristfunktion) (kal : Fristkalender) (t a : Datum)
    (hink : inkrafttreten.toTag ≤ t.toTag) (hvor : t.toTag ≤ a.toTag)
    (hfrist : (f.ende kal (t.plusJahre 2).toTag).rechtzeitig a.toTag = .ja) :
    beginn f kal (.oeffentlich t) a = .mitVerwertung t := by
  unfold beginn
  have h1 : ¬ a.toTag < inkrafttreten.toTag := Nat.not_lt.mpr (Nat.le_trans hink hvor)
  have h2 : ¬ t.toTag < inkrafttreten.toTag := Nat.not_lt.mpr hink
  have h3 : ¬ a.toTag < t.toTag := Nat.not_lt.mpr hvor
  simp [h1, h2, h3, hfrist, AustrianLawLean.Grundlagen.GrundverkehrFrist.offenBis]

/-! ## Beispiele und Grenzfälle -/

/-- Am letzten Tag der Frist (3. Mai 2022) noch mit Verwertung, am ersten Tag danach nicht. Ohne Verschiebung. -/
example : beginn (.handlung .keine) argKalender (.oeffentlich ⟨2020, 5, 3⟩) ⟨2022, 5, 3⟩ = .mitVerwertung ⟨2020, 5, 3⟩ := by decide
example : beginn (.handlung .keine) argKalender (.oeffentlich ⟨2020, 5, 3⟩) ⟨2022, 5, 4⟩ = .keinSchutz := by decide

/-- Frist, die das Frühjahr 2020 berührt (Verwertung am 1. April 2018, rechnerisches Ende 1. April 2020): am 2. April 2020 `offen`,
    ein Jahr später sicher `keinSchutz`. -/
example : beginn (.handlung .keine) argKalender (.oeffentlich ⟨2018, 4, 1⟩) ⟨2020, 4, 2⟩ = .offen
    ∧ beginn (.handlung .keine) argKalender (.oeffentlich ⟨2018, 4, 1⟩) ⟨2021, 4, 1⟩ = .keinSchutz := by decide +kernel

/-- Anmeldung am Tag der Verwertung selbst: die Verwertung ist nicht nach der Anmeldung (`t ≤ a`), also gilt sie. -/
example : beginn (.handlung .keine) argKalender (.oeffentlich ⟨2020, 5, 3⟩) ⟨2020, 5, 3⟩ = .mitVerwertung ⟨2020, 5, 3⟩ := by decide

/-- Vor der Verwertung angemeldet: der Anmeldetag gilt. -/
example : beginn (.handlung .keine) argKalender (.oeffentlich ⟨2020, 5, 3⟩) ⟨2020, 5, 2⟩ = .mitAnmeldung ⟨2020, 5, 2⟩ := by decide

/-- Nur vertraulich verwertet oder nicht verwertet: der Anmeldetag gilt, auch nach zwei Jahren. -/
example : beginn (.handlung .keine) argKalender .vertraulich ⟨2030, 1, 1⟩ = .mitAnmeldung ⟨2030, 1, 1⟩ := by decide
example : beginn (.handlung .keine) argKalender .keine ⟨2030, 1, 1⟩ = .mitAnmeldung ⟨2030, 1, 1⟩ := by decide

/-- Die Verschiebung ist ein Parameter. Die Verwertung am 1. Mai 2020 und die Frist am Sonntag, dem 1. Mai 2022: Mit
    § 33 Abs 2 AVG endet die Frist am Montag, dem 2. Mai 2022. Die Rechnung ohne Verschiebung (`keinSchutz`) ist nur der
    Vergleich und keine Aussage über das Recht: Art 5 EuFrÜb verschiebt bei gesetzlichen Fristen auf den nächsten Werktag. -/
example : beginn (.handlung .keine) argKalender (.oeffentlich ⟨2020, 5, 1⟩) ⟨2022, 5, 2⟩ = .keinSchutz := by decide
example : beginn (.handlung .avg33) argKalender (.oeffentlich ⟨2020, 5, 1⟩) ⟨2022, 5, 2⟩ = .mitVerwertung ⟨2020, 5, 1⟩ := by decide

/-- Der Schutz endet spätestens am 31. Dezember 2030 nach einem Beginn am 31. Dezember 2020 und am 31. Dezember 2031 nach einem Beginn
    am 1. Jänner 2021 (Kalenderjahr-Grenze). -/
example : spaetestensEnde ⟨2020, 12, 31⟩ = ⟨2030, 12, 31⟩ := by decide
example : spaetestensEnde ⟨2021, 1, 1⟩ = ⟨2031, 12, 31⟩ := by decide

end AustrianLawLean.HalblSchG.Schutzbeginn
