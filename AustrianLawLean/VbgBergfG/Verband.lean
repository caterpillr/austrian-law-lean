import AustrianLawLean.VbgBergfG.Befugnis

/-!
# Vorarlberger Bergführerverband: Mitgliedschaft, Wirkungsbereiche, Organe, Satzung und Aufsicht (§§ 36 Abs 3, 37 Abs 1 und 2, 39 bis 42)

Fassung: RIS, Landesrecht Vorarlberg, Gesetzesnummer `20000436` (Abruf 27. Dezember 2026). Dokumentnummern: § 36 `LVB40039733`,
§ 37 `LVB40039734`, § 42 `LVB40039736` (ab 1. März 2020), § 39 `LVB40011857`, § 40 `LVB40011858`, § 41 `LVB40011859` (ab 13. Mai 2016).

## Geltungsbeginn

Die Funktionen antworten vor dem Beginn der verwendeten Fassung mit `none` (§§ 36, 37, 42: 1. März 2020; §§ 39 bis 41: 13. Mai 2016).

## Wortlaut

* **§ 36 Abs 3:** „Die Mitgliedschaft endet zugleich mit dem Erlöschen der Konzession des Bergführers, des Canyoning-Führers oder des
  Sportkletterlehrers, der Anerkennung als Bergführeranwärter, als Canyoning-Führeranwärter oder als Sportkletterlehreranwärter bzw.
  der Berechtigung als Wanderführer.“
* **§ 39 Abs 1 Satz 2:** „Die Vollversammlung wählt die anderen Organe für die Dauer von vier Jahren.“
* **§ 39 Abs 4:** „Von den weiteren Ausschussmitgliedern (Abs. 3) ist zumindest je eines aus den Bergführern, den Canyoning-Führern, den
  Sportkletterlehrern und den Wanderführern zu wählen.“
* **§ 40 Abs 2:** „Zum Obmann kann nur ein Bergführer gewählt werden.“
* **§ 41 Abs 5:** „Beschlüsse über die Erlassung oder Änderung der Satzung bedürfen der Zweidrittelmehrheit.“
* **§ 42 Abs 4 Satz 2:** „Der Obmann hat diesem Verlangen binnen zwei Wochen zu entsprechen.“
* **§ 42 Abs 6 Satz 2:** „Die Landesregierung hat auf Antrag von mindestens einem Zehntel der bei der Wahl anwesenden Mitglieder des
  Bergführerverbandes oder von Amts wegen rechtswidrige Wahlen mit Bescheid aufzuheben, wenn die Rechtswidrigkeit das Wahlergebnis
  beeinflusst haben könnte; ein solcher Antrag ist binnen vier Wochen nach Durchführung der Wahl bei der Landesregierung einzubringen.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Lesarten

* § 36 Abs 3 nennt das Erlöschen; § 18 nennt daneben Verzicht und Widerruf als eigene Arten des Endes. Ob auch sie die
  Mitgliedschaft beenden, lässt das Modell `offen`. Das Ruhen beendet die Konzession nicht.
* § 41 Abs 5 nennt die Bezugsgröße der Zweidrittelmehrheit nicht (abgegebene Stimmen oder anwesende Mitglieder): Reicht es nur nach
  einer der beiden, ist das Ergebnis `offen`.
* § 42 Abs 6: Der Antrag braucht mindestens ein Zehntel der bei der Wahl Anwesenden; die Frist läuft vom Tag der Wahl, das Ende an
  einem freien Tag bleibt `offen`. Von Amts wegen ist keine Frist genannt.

* `zweidrittel` rechnet ohne Tag; den Stichtag setzt `satzungWirksam`.
* § 42 Abs 6: Die Aufhebung von Amts wegen ist eine Pflicht; der Antrag (`wahlantragWirksam`) ändert an ihr nichts.

## Befunde

* **Verzicht und Mitgliedschaft:** Die Mitgliedschaft endet nach dem Wortlaut mit dem „Erlöschen“; für Verzicht und Widerruf, die § 18
  anders nennt, ist die Antwort offen (`verzicht_offen`).
* **Aufsicht nur im eigenen Wirkungsbereich:** Die Aufsicht nach § 42 erstreckt sich auf den eigenen Wirkungsbereich; im übertragenen
  unterliegt der Verband den Weisungen der Landesregierung (`aufsicht_wirkungsbereich`).

## Nicht modelliert

* § 36 Abs 1 und 4, § 37 Abs 3 und 4 (Datenverarbeitung, Dachorganisation), § 38 (Überwachung ohne Zahl oder Frist), § 39 Abs 2 und 3,
  § 40 Abs 3, § 41 Abs 1 bis 4 (Inhalt der Satzung, Stimmrecht), § 42 Abs 2, 3, 7 und 8, § 43 (nicht im Bestand).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 36–42 Vbg. Bergführergesetz | `wahlantrag_grenzen`

namespace AustrianLawLean.VbgBergfG.Verband

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)
open AustrianLawLean.VbgBergfG.Befugnis (ab geltungsbeginn2016 geltungsbeginn2020)

/-- Was mit der Konzession, Anerkennung oder Berechtigung geschehen ist. -/
inductive Ende where
  | erloschen
  | verzicht
  | widerruf
  | ruht
  | keines
  deriving DecidableEq, Repr

/-- § 36 Abs 3: Ist die Mitgliedschaft beendet? -/
def mitgliedschaftBeendet (tag : Datum) (e : Ende) : Option Wertung :=
  ab geltungsbeginn2020 tag <|
    match e with
    | .erloschen => .ja
    | .verzicht | .widerruf => .offen
    | .ruht | .keines => .nein

/-- Erlöschen beendet, Ruhen nicht. -/
theorem verbandsmitgliedschaft_faelle :
    mitgliedschaftBeendet ⟨2026, 1, 1⟩ .erloschen = some .ja ∧ mitgliedschaftBeendet ⟨2026, 1, 1⟩ .ruht = some .nein ∧
    mitgliedschaftBeendet ⟨2026, 1, 1⟩ .keines = some .nein ∧ mitgliedschaftBeendet ⟨2020, 2, 29⟩ .erloschen = none := by decide

/-- § 36 Abs 3 sagt zu Verzicht und Widerruf nichts Eindeutiges (entfaltet nur die Definition). -/
theorem verzicht_offen :
    mitgliedschaftBeendet ⟨2026, 1, 1⟩ .verzicht = some .offen ∧ mitgliedschaftBeendet ⟨2026, 1, 1⟩ .widerruf = some .offen := by
  decide

/-- Wirkungsbereich (§ 37). -/
inductive Wirkungsbereich where
  /-- Abs 1: übertragen, nach den Weisungen der Landesregierung. -/
  | uebertragen
  /-- Abs 2: eigen. -/
  | eigen
  deriving DecidableEq, Repr

/-- Die Aufgaben des § 37 Abs 1 und 2. -/
inductive Aufgabe where
  /-- Abs 1 lit a: Überwachung der Berufstätigkeit und der Schulen. -/
  | ueberwachung
  /-- Abs 1 lit b: die übertragenen Angelegenheiten (etwa § 17, § 20, § 21, § 23, § 24, § 26). -/
  | uebertrageneAngelegenheit
  /-- Abs 2 lit a und b: Satzung und Sitz. -/
  | satzung
  /-- Abs 2 lit c: Wahl der Organe. -/
  | wahl
  /-- Abs 2 lit d und e: Bedienstete und Mitgliedsbeiträge. -/
  | personalUndBeitraege
  /-- Abs 2 lit f bis k: Stellungnahmen, Förderung, Unfallverhütung, Kooperation, Interessenvertretung. -/
  | foerderungUndVertretung
  deriving DecidableEq, Repr

/-- § 37 Abs 1 und 2. -/
def bereich : Aufgabe → Wirkungsbereich
  | .ueberwachung | .uebertrageneAngelegenheit => .uebertragen
  | _ => .eigen

/-- § 42 Abs 1: Prüft die Aufsicht der Landesregierung die Aufgabe (Verstöße gegen Gesetze und Verordnungen)? Nur im eigenen
    Wirkungsbereich. -/
def aufsicht (tag : Datum) (a : Aufgabe) : Option Bool :=
  ab geltungsbeginn2020 tag (decide (bereich a = .eigen))

/-- Überwachung und Übertragenes sind weisungsgebunden, alles andere steht unter Aufsicht (entfaltet nur die Definition). -/
theorem aufsicht_wirkungsbereich :
    aufsicht ⟨2026, 1, 1⟩ .ueberwachung = some false ∧ aufsicht ⟨2026, 1, 1⟩ .uebertrageneAngelegenheit = some false ∧
    aufsicht ⟨2026, 1, 1⟩ .satzung = some true ∧ aufsicht ⟨2026, 1, 1⟩ .wahl = some true ∧
    aufsicht ⟨2026, 1, 1⟩ .personalUndBeitraege = some true ∧ aufsicht ⟨2026, 1, 1⟩ .foerderungUndVertretung = some true ∧
    aufsicht ⟨2020, 2, 29⟩ .satzung = none := by decide

/-- Berufsgruppen des Verbandes. -/
inductive Gruppe where
  | bergfuehrer
  | canyoningfuehrer
  | sportkletterlehrer
  | wanderfuehrer
  deriving DecidableEq, Repr

/-- § 39 Abs 4 und § 40 Abs 2: Ist die Zusammensetzung von Obmann und Ausschuss gesetzmäßig? `weitere`: die Gruppen der weiteren
    Ausschussmitglieder. -/
def ausschussZulaessig (tag : Datum) (obmann : Gruppe) (weitere : List Gruppe) : Option Bool :=
  ab geltungsbeginn2016 tag <|
    decide (obmann = .bergfuehrer) && weitere.contains .bergfuehrer && weitere.contains .canyoningfuehrer &&
      weitere.contains .sportkletterlehrer && weitere.contains .wanderfuehrer

/-- Jede Gruppe muss unter den weiteren Mitgliedern sein, der Obmann zählt nicht mit. -/
theorem ausschuss_faelle :
    ausschussZulaessig ⟨2026, 1, 1⟩ .bergfuehrer [.bergfuehrer, .canyoningfuehrer, .sportkletterlehrer, .wanderfuehrer] = some true ∧
    ausschussZulaessig ⟨2026, 1, 1⟩ .wanderfuehrer [.bergfuehrer, .canyoningfuehrer, .sportkletterlehrer, .wanderfuehrer] = some false ∧
    ausschussZulaessig ⟨2026, 1, 1⟩ .bergfuehrer [.canyoningfuehrer, .sportkletterlehrer, .wanderfuehrer] = some false ∧
    ausschussZulaessig ⟨2026, 1, 1⟩ .bergfuehrer [.bergfuehrer, .sportkletterlehrer, .wanderfuehrer] = some false ∧
    ausschussZulaessig ⟨2026, 1, 1⟩ .bergfuehrer [.bergfuehrer, .canyoningfuehrer, .wanderfuehrer] = some false ∧
    ausschussZulaessig ⟨2026, 1, 1⟩ .bergfuehrer [.bergfuehrer, .canyoningfuehrer, .sportkletterlehrer] = some false := by decide

/-- § 39 Abs 1 Satz 2: Funktionsperiode der gewählten Organe: Ist sie am Tag `tag` abgelaufen? Am vierten Jahrestag `offen`. -/
def funktionsperiodeAbgelaufen (wahl tag : Datum) : Option Wertung :=
  if Datum.lt tag wahl then none else
  ab geltungsbeginn2016 wahl <|
    let ende := wahl.plusJahre 4
    if Datum.lt tag ende then .nein else if tag = ende then .offen else .ja

/-- Vier Jahre, beide Seiten. -/
theorem verbandswahl_periode_grenzen :
    funktionsperiodeAbgelaufen ⟨2022, 5, 5⟩ ⟨2026, 5, 4⟩ = some .nein ∧
    funktionsperiodeAbgelaufen ⟨2022, 5, 5⟩ ⟨2026, 5, 5⟩ = some .offen ∧
    funktionsperiodeAbgelaufen ⟨2022, 5, 5⟩ ⟨2026, 5, 6⟩ = some .ja ∧
    funktionsperiodeAbgelaufen ⟨2022, 5, 5⟩ ⟨2022, 5, 4⟩ = none := by decide +kernel

/-- § 41 Abs 5: Zweidrittelmehrheit. Die Bezugsgröße nennt der Text nicht; `ja` nur, wenn zwei Drittel der anwesenden Mitglieder
    zustimmen, `nein`, wenn nicht einmal zwei Drittel der abgegebenen Stimmen zustimmen. `none` bei unmöglichen Zahlen. -/
def zweidrittel (zustimmungen abgegeben anwesend : Nat) : Option Wertung :=
  if abgegeben > anwesend || zustimmungen > abgegeben || abgegeben == 0 then none
  else if 2 * anwesend ≤ 3 * zustimmungen then some .ja
  else if 3 * zustimmungen < 2 * abgegeben then some .nein
  else some .offen

/-- Die Grenze nach beiden Lesarten. -/
theorem zweidrittel_grenzen :
    zweidrittel 20 30 30 = some .ja ∧ zweidrittel 19 30 30 = some .nein ∧ zweidrittel 14 21 30 = some .offen ∧
    zweidrittel 13 21 30 = some .nein ∧ zweidrittel 1 0 30 = none ∧ zweidrittel 31 31 30 = none ∧ zweidrittel 5 4 30 = none := by
  decide

/-- § 41 Abs 5 und § 42 Abs 5: Ist der Beschluss über die Satzung wirksam? Er braucht die Mehrheit und die Genehmigung. -/
def satzungWirksam (tag : Datum) (mehrheit : Wertung) (genehmigt : Bool) : Option Wertung :=
  ab geltungsbeginn2020 tag (mehrheit.und (Wertung.ofBool genehmigt))

/-- Ohne Genehmigung nie. -/
theorem satzung_ohne_genehmigung (tag : Datum) (m : Wertung) (h : Datum.le geltungsbeginn2020 tag = true) :
    satzungWirksam tag m false = some .nein := by
  cases m <;> simp [satzungWirksam, ab, h] <;> rfl

example : satzungWirksam ⟨2026, 1, 1⟩ .ja false = some .nein := satzung_ohne_genehmigung _ _ (by decide)

/-- Mit Genehmigung hängt es an der Mehrheit. -/
theorem satzung_mit_genehmigung :
    satzungWirksam ⟨2026, 1, 1⟩ .ja true = some .ja ∧ satzungWirksam ⟨2026, 1, 1⟩ .nein true = some .nein ∧
    satzungWirksam ⟨2026, 1, 1⟩ .offen true = some .offen := by decide

/-- § 42 Abs 4: Hat der Obmann dem Verlangen der Landesregierung, die Vollversammlung einzuberufen, binnen zwei Wochen entsprochen? -/
def einberufungRechtzeitig (verlangen einberufen : Datum) : Option Wertung :=
  if Datum.lt einberufen verlangen then none else
  ab geltungsbeginn2020 verlangen (rechtzeitigMitOderOhneVerschiebung (verlangen.plusTage 14) einberufen)

/-- Zwei Wochen, beide Seiten; ein Ende am Samstag (14. März 2026) ergibt am Montag `offen`. -/
theorem einberufung_frist :
    einberufungRechtzeitig ⟨2026, 3, 3⟩ ⟨2026, 3, 17⟩ = some .ja ∧
    einberufungRechtzeitig ⟨2026, 3, 3⟩ ⟨2026, 3, 18⟩ = some .nein ∧
    einberufungRechtzeitig ⟨2026, 2, 28⟩ ⟨2026, 3, 16⟩ = some .offen ∧
    einberufungRechtzeitig ⟨2026, 3, 3⟩ ⟨2026, 3, 2⟩ = none := by decide +kernel

/-- § 42 Abs 6 Satz 2: Hat die Landesregierung die Wahl aufzuheben? Sie hat rechtswidrige Wahlen auch von Amts wegen aufzuheben, wenn
    die Rechtswidrigkeit das Ergebnis beeinflusst haben könnte; ein Antrag ändert daran nichts. -/
def wahlAufzuheben (wahl : Datum) (rechtswidrig koennteBeeinflusst : Wertung) : Option Wertung :=
  ab geltungsbeginn2020 wahl (rechtswidrig.und koennteBeeinflusst)

/-- § 42 Abs 6 Satz 2: Ist der Antrag der Mitglieder wirksam? Mindestens ein Zehntel der bei der Wahl Anwesenden, binnen vier Wochen. -/
def wahlantragWirksam (wahl : Datum) (antragsteller anwesend : Nat) (antragstag : Datum) : Option Wertung :=
  if antragsteller > anwesend || anwesend == 0 || Datum.lt antragstag wahl then none else
  ab geltungsbeginn2020 wahl <|
    if decide (anwesend ≤ 10 * antragsteller) then rechtzeitigMitOderOhneVerschiebung (wahl.plusTage 28) antragstag else .nein

/-- Die Pflicht zur Aufhebung. -/
theorem wahl_aufzuheben_faelle :
    wahlAufzuheben ⟨2026, 5, 8⟩ .ja .ja = some .ja ∧ wahlAufzuheben ⟨2026, 5, 8⟩ .ja .nein = some .nein ∧
    wahlAufzuheben ⟨2026, 5, 8⟩ .offen .ja = some .offen ∧ wahlAufzuheben ⟨2020, 2, 29⟩ .ja .ja = none := by decide

/-- Ein Zehntel und vier Wochen, beide Seiten. -/
theorem wahlantrag_grenzen :
    wahlantragWirksam ⟨2026, 5, 8⟩ 5 50 ⟨2026, 6, 5⟩ = some .ja ∧
    wahlantragWirksam ⟨2026, 5, 8⟩ 4 50 ⟨2026, 6, 5⟩ = some .nein ∧
    wahlantragWirksam ⟨2026, 5, 8⟩ 5 50 ⟨2026, 6, 6⟩ = some .nein ∧
    wahlantragWirksam ⟨2026, 5, 8⟩ 51 50 ⟨2026, 5, 9⟩ = none ∧
    wahlantragWirksam ⟨2026, 5, 8⟩ 5 50 ⟨2026, 5, 7⟩ = none := by decide +kernel

end AustrianLawLean.VbgBergfG.Verband
