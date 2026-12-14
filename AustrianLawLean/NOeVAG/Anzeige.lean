/-!
# NÖ Veranstaltungsgesetz: Zuständigkeit für die Anmeldung, Fristen und Strafrahmen (§§ 4, 12, 14)

Fassung: RIS, Landesrecht konsolidiert, geltende Fassung vom 14. Dezember 2026, Gesetzesnummer 20000630
(„StF: LGBl. 7070-0“, zuletzt geändert durch LGBl. Nr. 25/2026). Dokumentnummern der geltenden Fassung (Einzelansicht,
RIS, 14. Dezember 2026): § 4 LNO40082633 (gültig ab 1. Jänner 2026), § 12 LNO40005254 (ab 1. Jänner 2015), § 14
LNO40082646 (ab 1. Jänner 2026). CC BY 4.0.

Wortlaut (Auszug, RIS):

§ 4 Abs 1: „Veranstaltungen sind vom Veranstalter […] bei der Gemeinde des Veranstaltungsortes, wenn die
Veranstaltung nur in einer Gemeinde stattfindet oder […] bei der Bezirksverwaltungsbehörde, wenn […] die
Höchstzahl der Besucher, die gleichzeitig die Veranstaltung besuchen können, 3000 Personen übersteigt […]
bei der Landesregierung, wenn […] sich die Veranstaltung über mehrere Bezirke erstreckt […] Musikfestivals
veranstaltet werden, bei denen die Höchstzahl der Besucher, die gleichzeitig die Veranstaltung besuchen können,
die Zahl von 50.000 Personen übersteigt […] schriftlich […] anzumelden.“

§ 4 Abs 2: „Veranstaltungen, sind bei der Gemeinde spätestens vier Wochen, sonst spätestens acht Wochen vor
Veranstaltungsbeginn anzumelden.“

§ 12 Abs 1 Z 1: „keine Anmeldung vorliegt oder die in der Anmeldung enthaltenen Angaben unrichtig oder
unvollständig sind und bei der Gemeinde nicht spätestens zwei Wochen, bei allen anderen Veranstaltungsbehörden
nicht spätestens vier Wochen vor der Veranstaltung vollständig nachgereicht werden“ (Untersagung und Abbruch).

§ 14 (Strafbestimmungen): Verwaltungsübertretung, „mit einer Geldstrafe bis zu € 7000,-, im Fall der
Uneinbringlichkeit mit einer Ersatzfreiheitsstrafe bis zu 6 Wochen“.

Rechtsprechung: nicht abgefragt. Landesrechtliche Entscheidungen (Lvwg, VwGH) zu § 4 oder § 12 sind nicht gesucht.

## Befunde

* **Die Zuständigkeit steigt mit der Größe, aber nicht überall gleich.** Eine Veranstaltung mit mehr als 3 000
  gleichzeitigen Besuchern ist nie mehr bei der Gemeinde anzumelden (`ueber_3000_nicht_gemeinde`). Die
  Landesregierung ist zuständig, sobald sich die Veranstaltung über mehrere Bezirke erstreckt, ein Motorsport
  außerhalb der StVO oder ein Freizeitpark hinzukommt (`landesregierung_bedingungen`) oder ein Musikfestival
  über 50 000 Besucher hat (`musikfestival_grenze`); die Grenze zur Bezirksverwaltungsbehörde ist `besucher_grenze`.
* **Die Nachreichung liegt näher am Beginn als die Anmeldung.** Für jede Stelle endet die Nachreichungsfrist
  später als die Anmeldefrist, also näher am Veranstaltungsbeginn (`nachreichung_spaeter_als_anmeldung`).
* **Grenzen beidseitig:** 28 Tage bei der Gemeinde, 56 Tage bei den übrigen Stellen (`gemeinde_frist_grenze`,
  `bezirk_frist_grenze`, `landesregierung_frist_grenze`).

## Annahmen und Lesarten

1. **Lesart Zuständigkeit:** Die Gemeinde ist zuständig, wenn keine höhere Stelle zuständig ist. Die Bedingungen
   einer Stelle sind Alternativen („wenn …“). Die Landesregierung geht vor, dann die Bezirksverwaltungsbehörde.
   Das Gesetz sagt das nicht ausdrücklich; es folgt aus der Reihenfolge der Abs 1 Z 1 bis Z 3.
2. **Lesart Wochen:** Eine Woche ist sieben Kalendertage; gezählt werden ganze Tage vor Veranstaltungsbeginn.
   Ob Wochenfristen nach § 32 AVG auf den nächsten Werktag fallen, ist hier nicht modelliert.
3. **Tatsachen als Eingabe:** Die Eingabe-Felder (Gemeinden, Bezirke, Besucherzahl, Tanz mit Schaumstoffen,
   Motorsport, Freizeitpark, Musikfestival) sind Pflichtfelder ohne Voreinstellung.

## Nicht modelliert

* § 3 (Veranstalter, Verlässlichkeit, Besucherhöchstzahl, Unterbrechungspflicht, § 3 Abs 4 und 5).
* § 5 (Inhalt der Anmeldung), § 6 (Verfahren, Stellungnahmen, Auflagen), § 7 (Bewilligung im Umherziehen,
  einschließlich der Verlässlichkeit nach § 7 Abs 4), § 8 bis § 8c (Tanzschulen und Anerkennung von Berufsqualifikationen).
* § 10 (Veranstaltungsbetriebsstätte), § 11, § 13, § 15 bis § 17a. § 14 Abs 2 (Verfall) nur dem Namen nach.
* Die Ausnahmen des § 1 Abs 4 (etwa Gastgewerbe, Schulen, Brauchtum).
* Die Strafhöhe wird nur als Zahl festgehalten (`hoechstStrafeEuro`), nicht nach Tatbestand bemessen.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.NOeVAG.Anzeige

/-- Zuständige Stelle für die Anmeldung (§ 4 Abs 1). -/
inductive Stelle where
  | gemeinde
  | bezirksverwaltungsbehoerde
  | landesregierung
  deriving DecidableEq, Repr

/-- Tatsachen einer Veranstaltung, soweit § 4 Abs 1 sie nennt. Alle Felder sind Pflicht,
ohne Voreinstellung. -/
structure Veranstaltung where
  /-- § 4 Abs 1 Z 2 lit a: Erstreckt sich die Veranstaltung über mehrere Gemeinden? (Die Gemeinde gilt nur, wenn
  „nur in einer Gemeinde“ stattfindet, Z 1.) -/
  mehrereGemeinden : Bool
  /-- § 4 Abs 1 Z 3 lit a: Erstreckt sie sich über mehrere Bezirke? -/
  mehrereBezirke : Bool
  /-- § 4 Abs 1 Z 2 lit b: Höchstzahl der gleichzeitigen Besucher. -/
  besucherGleichzeitig : Nat
  /-- § 4 Abs 1 Z 2 lit c: Tanzveranstaltung mit Stoffen (Schaum, Styropor). -/
  tanzMitSchaumStoffen : Bool
  /-- § 4 Abs 1 Z 3 lit b: Motorsport außerhalb des Geltungsbereiches der StVO. -/
  motorsportAusserhalbStvo : Bool
  /-- § 4 Abs 1 Z 3 lit c: Betrieb eines Freizeit- oder Themenparks oder gefährliche Tiere. -/
  freizeitparkOderGefaehrlicheTiere : Bool
  /-- § 4 Abs 1 Z 3 lit d: Musikfestival (wirkt nur mit mehr als 50 000 Besuchern). -/
  musikfestival : Bool

/-- § 4 Abs 1 Z 3: Landesregierung. Lesart: jede der Bedingungen genügt. -/
def landesregierungZustaendig (v : Veranstaltung) : Prop :=
  v.mehrereBezirke = true ∨ v.motorsportAusserhalbStvo = true ∨ v.freizeitparkOderGefaehrlicheTiere = true
    ∨ (v.musikfestival = true ∧ 50000 < v.besucherGleichzeitig)

/-- § 4 Abs 1 Z 2: Bezirksverwaltungsbehörde. Lesart: jede der Bedingungen genügt. -/
def bezirkZustaendig (v : Veranstaltung) : Prop :=
  v.mehrereGemeinden = true ∨ 3000 < v.besucherGleichzeitig ∨ v.tanzMitSchaumStoffen = true

instance (v : Veranstaltung) : Decidable (landesregierungZustaendig v) := by
  unfold landesregierungZustaendig; infer_instance

instance (v : Veranstaltung) : Decidable (bezirkZustaendig v) := by
  unfold bezirkZustaendig; infer_instance

/-- § 4 Abs 1: die Landesregierung geht vor, dann die Bezirksverwaltungsbehörde, sonst die Gemeinde
(Lesart, siehe Dateikopf). -/
def zustaendigkeit (v : Veranstaltung) : Stelle :=
  if landesregierungZustaendig v then .landesregierung
  else if bezirkZustaendig v then .bezirksverwaltungsbehoerde
  else .gemeinde

/-- § 4 Abs 2: „bei der Gemeinde spätestens vier Wochen, sonst spätestens acht Wochen vor
Veranstaltungsbeginn“. Lesart: eine Woche sind sieben Tage. -/
def anmeldefristTage : Stelle → Nat
  | .gemeinde => 28
  | _ => 56

/-- § 12 Abs 1 Z 1: Nachreichung „bei der Gemeinde … zwei Wochen, bei allen anderen … vier Wochen vor
der Veranstaltung“. Lesart wie oben. -/
def nachreichungsfristTage : Stelle → Nat
  | .gemeinde => 14
  | _ => 28

/-- § 4 Abs 2: Kommt die Anmeldung `tage` Tage vor Beginn bei der Stelle an, ist sie rechtzeitig. -/
def anmeldungRechtzeitig (s : Stelle) (tage : Nat) : Bool :=
  decide (anmeldefristTage s ≤ tage)

/-- § 4 Abs 2, Gemeinde: am 28. Tag vor Beginn noch rechtzeitig, am 27. Tag nicht mehr. -/
theorem gemeinde_frist_grenze :
    anmeldungRechtzeitig .gemeinde 28 = true ∧ anmeldungRechtzeitig .gemeinde 27 = false := by
  decide

/-- § 4 Abs 2, Landesregierung (wie die übrigen Stellen, „sonst spätestens acht Wochen“): am 56. Tag noch rechtzeitig,
am 55. nicht mehr. -/
theorem landesregierung_frist_grenze :
    anmeldungRechtzeitig .landesregierung 56 = true ∧ anmeldungRechtzeitig .landesregierung 55 = false := by
  decide

/-- § 4 Abs 2, Bezirksverwaltungsbehörde: am 56. Tag vor Beginn noch rechtzeitig, am 55. nicht mehr. -/
theorem bezirk_frist_grenze :
    anmeldungRechtzeitig .bezirksverwaltungsbehoerde 56 = true ∧
      anmeldungRechtzeitig .bezirksverwaltungsbehoerde 55 = false := by
  decide

/-- § 12 Abs 1 Z 1: Die Nachreichungsfrist liegt für jede Stelle näher am Veranstaltungsbeginn als die
Anmeldefrist (kleinere Zahl Tage vor Beginn). -/
theorem nachreichung_spaeter_als_anmeldung (s : Stelle) :
    nachreichungsfristTage s < anmeldefristTage s := by
  cases s <;> decide

/-- § 4 Abs 1 Z 2 lit b: Ab 3 001 gleichzeitigen Besuchern ist die Gemeinde nicht mehr zuständig. -/
theorem ueber_3000_nicht_gemeinde (v : Veranstaltung) (h : 3000 < v.besucherGleichzeitig) :
    zustaendigkeit v ≠ .gemeinde := by
  unfold zustaendigkeit
  by_cases hl : landesregierungZustaendig v
  · simp [hl]
  · simp [hl, bezirkZustaendig, h]

/-- Beispiel ohne Besonderheiten: Gemeinde. -/
def beispielBasis : Veranstaltung :=
  ⟨false, false, 0, false, false, false, false⟩

/-- § 4 Abs 1 Z 3 lit a bis c: jede dieser Bedingungen allein führt zur Landesregierung. -/
theorem landesregierung_bedingungen :
    zustaendigkeit { beispielBasis with mehrereBezirke := true } = .landesregierung ∧
      zustaendigkeit { beispielBasis with motorsportAusserhalbStvo := true } = .landesregierung ∧
      zustaendigkeit { beispielBasis with freizeitparkOderGefaehrlicheTiere := true } = .landesregierung := by
  decide

/-- § 4 Abs 1 Z 2 lit b: die Grenze bei 3 000 (noch Gemeinde) und 3 001 (Bezirk). -/
theorem besucher_grenze :
    zustaendigkeit { beispielBasis with besucherGleichzeitig := 3000 } = .gemeinde ∧
      zustaendigkeit { beispielBasis with besucherGleichzeitig := 3001 } =
        .bezirksverwaltungsbehoerde := by
  decide

/-- § 4 Abs 1 Z 3 lit d: Musikfestival mit 50 000 Besuchern (noch Bezirk) und 50 001 (Landesregierung). -/
theorem musikfestival_grenze :
    zustaendigkeit { beispielBasis with musikfestival := true, besucherGleichzeitig := 50000 } =
        .bezirksverwaltungsbehoerde ∧
      zustaendigkeit { beispielBasis with musikfestival := true, besucherGleichzeitig := 50001 } =
        .landesregierung := by
  decide

example : zustaendigkeit beispielBasis = .gemeinde := by decide

example : zustaendigkeit { beispielBasis with mehrereGemeinden := true } =
    .bezirksverwaltungsbehoerde := by
  decide

example : zustaendigkeit { beispielBasis with mehrereBezirke := true, besucherGleichzeitig := 10 } =
    .landesregierung := by
  decide

/-- § 14: Geldstrafe bis zu 7 000 Euro. -/
def hoechstStrafeEuro : Nat := 7000

/-- § 14: Ersatzfreiheitsstrafe bis zu sechs Wochen. -/
def ersatzfreiheitsstrafeWochen : Nat := 6

example : hoechstStrafeEuro = 7000 ∧ ersatzfreiheitsstrafeWochen = 6 := by decide

end AustrianLawLean.NOeVAG.Anzeige
