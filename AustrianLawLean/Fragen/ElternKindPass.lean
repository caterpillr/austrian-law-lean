import AustrianLawLean.EKPG.Geltung
import AustrianLawLean.EKPG.Untersuchungsprogramm
import AustrianLawLean.EKPG.Datenhaltung

/-!
# Fragen: Eltern-Kind-Pass

Beispielfragen an die Module `EKPG/Untersuchungsprogramm.lean`, `EKPG/Geltung.lean` und `EKPG/Datenhaltung.lean`. Die Antworten gelten im Modell
(siehe Dateikopf der Module, besonders die Lesarten zu Lebenswochen, Lebensmonaten und Schwangerschaftswochen): Die Lebenswoche
zählt im Modell die Lebenstage ab dem Geburtstag (Tag 0 bis 6); wo es auf einen Tag ankommt (letzter Tag der ersten Lebenswoche,
Schließungstag des eEKP, siebenter Tag des Zugriffs), steht die Lesart in der Antwort. Die Fristen des § 7 KBGG für den Nachweis
rechnet `KBGG.ElternKindPass`; diese Fragen verwenden sie nur bei der Sperre. Die Antworten sprechen mit ‚Sie‘. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.ElternKindPass

open AustrianLawLean.Grundlagen
open AustrianLawLean.EKPG.Untersuchungsprogramm
open AustrianLawLean.EKPG.Untersuchungsprogramm.Schwangerenuntersuchung
open AustrianLawLean.EKPG.Untersuchungsprogramm.Kindesuntersuchung
open AustrianLawLean.EKPG.Datenhaltung
open AustrianLawLean.EKPG.Geltung

/-- **Frage:** Mein Kind ist am 15. März 2027 geboren. Muss die erste Untersuchung des Kindes in der ersten Lebenswoche liegen?
    **Antwort:** Ja (Lebenswoche im Modell: Tag 0 bis 6 nach der Geburt): am 21. März 2027 geht es noch, am
    22. März 2027 nicht mehr. Das ist eine Lesart: Zählt man die Woche wie eine Frist nach § 903 ABGB (der Geburtstag zählt nicht
    mit), wäre auch der 22. März noch in der ersten Lebenswoche. Ob eine Überschreitung für das Kinderbetreuungsgeld schadet, hängt
    davon ab, ob sie zu vertreten ist (§ 11 EKPUV; dort Wertung, im Modell offen). -/
theorem frage_erste_kindesuntersuchung :
    imFenster ⟨2027, 3, 15⟩ k1.fenster ⟨2027, 3, 21⟩ = true ∧ imFenster ⟨2027, 3, 15⟩ k1.fenster ⟨2027, 3, 22⟩ = false := by
  decide +kernel

/-- **Frage:** Zählen der Ultraschall und das Gesundheitsgespräch zu den Untersuchungen, die ich für das Kinderbetreuungsgeld in
    voller Höhe brauche? **Antwort:** Nein. Voraussetzung sind nur fünf ärztliche Untersuchungen der Schwangeren und fünf des
    Kindes (§ 2 EKPUV); alle weiteren, auch die 6. bis 9. Kindesuntersuchung, sind freiwillig. Der Satz zeigt die Zahl und die Auswahl der
    Pflichtuntersuchungen; dass Ultraschall und Gesundheitsgespräch in `kbgErfuellt` nicht vorkommen, ergibt sich aus dem
    Aufbau der Definition (kein Satz). -/
theorem frage_pflicht_und_freiwillig :
    (alleKindesuntersuchungen.filter Kindesuntersuchung.pflicht) = [k1, k2, k3, k4, k5] ∧
    alleSchwangerenuntersuchungen.length = 5 := by
  decide

/-- **Frage:** Müssen Sie die erste und die zweite Schwangerenuntersuchung nachholen, wenn Sie erst in der 24. Woche von Ihrer Schwangerschaft erfahren?
    **Antwort:** Nein, wenn die Schwangerschaft trotz ärztlicher Untersuchung erst nach der 20. Woche feststellbar war. Nein auch, wenn Sie glaubhaft machen, dass es keinen Anlass für eine Untersuchung gab. Dann genügen die Untersuchungen ab der Feststellung. Die Laboruntersuchungen brauchen Sie trotzdem, und ob die Voraussetzung vorliegt, ist eine Beurteilung im Einzelfall. -/
theorem frage_spaet_festgestellt :
    erforderlich { festgestelltInWoche := 24, geburtInWoche := 40, keinAnlassGlaubhaft := .ja } erste = .nein ∧
    erforderlich { festgestelltInWoche := 24, geburtInWoche := 40, keinAnlassGlaubhaft := .ja } zweite = .nein ∧
    erforderlich { festgestelltInWoche := 24, geburtInWoche := 40, keinAnlassGlaubhaft := .ja } dritte = .ja ∧
    erforderlich { festgestelltInWoche := 24, geburtInWoche := 40, keinAnlassGlaubhaft := .ja } vierte = .ja ∧
    erforderlich { festgestelltInWoche := 24, geburtInWoche := 40, keinAnlassGlaubhaft := .ja } fuenfte = .ja ∧
    erforderlich { festgestelltInWoche := 24, geburtInWoche := 40 } erste = .offen ∧
    erforderlich { festgestelltInWoche := 24, geburtInWoche := 40 } zweite = .offen := by
  decide

/-- **Frage:** Dürfen Sie die erste Laboruntersuchung weglassen, wenn Sie die erste Schwangerenuntersuchung nach später Feststellung nicht nachholen müssen?
    **Antwort:** Nein, nach unserer Lesart brauchen Sie die Laboruntersuchung trotzdem. Fehlt sie aus Ihrem Verschulden, gibt es das Kinderbetreuungsgeld nicht in voller Höhe. Konnten Sie nichts dafür, schadet es nicht. -/
theorem frage_labor_nachholen (n : Nachweis) (h : n.laborErsteRechtzeitig = false)
    (hw : n.laborErsteNichtZuVertreten = .nein) :
    kbgErfuellt { festgestelltInWoche := 24, geburtInWoche := 40, keinAnlassGlaubhaft := .ja } n = .nein ∧
    kbgErfuellt { festgestelltInWoche := 24, geburtInWoche := 40, keinAnlassGlaubhaft := .ja }
      { allesRechtzeitig with laborErsteRechtzeitig := false, laborErsteNichtZuVertreten := .ja } = .ja :=
  ⟨labor_erste_unentbehrlich _ n h hw, by decide⟩

/-- **Frage:** Entscheidet die neue Untersuchungsliste über Ihr Kinderbetreuungsgeld in voller Höhe, wenn die Schwangerschaft am 30. September 2026 bestätigt wurde und das Kind am 28. Februar 2027 kommt?
    **Antwort:** Offen, denn die neue Regel gilt erst für Bestätigungen nach dem 30. September 2026 und für Geburten ab 1. März 2027. Was für frühere Fälle gilt, ist offen. Kommt Ihr Kind am 1. März 2027 zur Welt, entscheidet die neue Liste. -/
theorem frage_alter_fall (v : Verlauf) (n : Nachweis) :
    untersuchungenFuerKbg (.amTag ⟨2026, 9, 30⟩) ⟨2027, 2, 28⟩ v n = .offen ∧
    untersuchungenFuerKbg (.amTag ⟨2026, 9, 30⟩) ⟨2027, 3, 1⟩ v n = kbgErfuellt v n :=
  ⟨untersuchungenFuerKbg_vor_maerz _ _ v n (by decide) (by decide), untersuchungenFuerKbg_ab_maerz _ _ v n (by decide)⟩

/-- **Frage:** Können Sie sich darauf berufen, nichts dafür zu können, wenn Ihre Sperre im elektronischen Eltern-Kind-Pass dazu führt, dass der Kasse Nachweise fehlen?
    **Antwort:** Nein, die Verantwortung liegt dann bei Ihnen. Die Bestätigungen über rechtzeitig gemachte Untersuchungen können Sie bis zum 18. Lebensmonat des Kindes nachbringen. Bei medizinischer Versorgung und Kosten dürfen Sie durch die Sperre nicht benachteiligt werden. -/
theorem frage_sperre (a : AustrianLawLean.KBGG.PauschalesKinderbetreuungsgeldKonto.Auslegung)
    (n : AustrianLawLean.KBGG.ElternKindPass.Nachweise) :
    AustrianLawLean.KBGG.ElternKindPass.unverschuldet a (nachSperre n) = .nein ∧
    (AustrianLawLean.KBGG.ElternKindPass.nachbringenGenuegt a n = true →
      AustrianLawLean.KBGG.ElternKindPass.vollerAnspruch a (nachSperre n) = .ja) := by
  constructor
  · cases a <;> cases h : n.hinderungInNachweisfrist <;>
      simp [AustrianLawLean.KBGG.ElternKindPass.unverschuldet, nachSperre, h]
  · intro h
    rw [sperre_nie_offen, h]
    simp [AustrianLawLean.Grundlagen.Wertung.Wertung.ofBool]

/-- **Frage:** Ist der elektronische Eltern-Kind-Pass meiner Tochter, geboren am 15. März 2027, am 23. Mai 2032 noch offen?
    **Antwort:** Ja, noch bis einschließlich 23. Mai 2032. Er wird zehn Tage nach dem Ende des Zeitraums geschlossen, in dem die neunte
    Kindesuntersuchung vorgenommen werden kann (Ende des 62. Lebensmonats am 14. Mai 2032), im Modell am 24. Mai 2032 (§ 4
    Abs 7 EKPG). Ob er am 24. Mai selbst schon geschlossen ist, ist eine Lesart („ist zu schließen“): Das Modell zählt den
    24. Mai als geschlossen, ohne Entscheidung ist er dort `offen`. Die Daten werden 30 Jahre nach diesem Zeitraum gelöscht. -/
theorem frage_ekp_kind :
    kindEkpOffen ⟨2027, 3, 15⟩ ⟨2032, 5, 23⟩ = true ∧ kindEkpOffen ⟨2027, 3, 15⟩ ⟨2032, 5, 24⟩ = false ∧
    kindEkpOffenW ⟨2027, 3, 15⟩ ⟨2032, 5, 24⟩ = .offen := by
  decide +kernel

/-- **Frage:** Mein Sohn ist am 10. Juni 2027 geboren. Er hat einen elektronischen Eltern-Kind-Pass. Darf er seine Rechte am elektronischen Eltern-Kind-Pass selbst
    wahrnehmen? **Antwort:** Offen bis zu seinem 14. Geburtstag am 10. Juni 2041 (§ 9 Abs 1 EKPG: es kommt auf die
    Entscheidungsfähigkeit an); ab dem 10. Juni 2041 wird sie im Zweifel vermutet (§ 9 Abs 2 EKPG). Ein festgestelltes Nein
    (etwa nach § 24 Abs 2 ABGB) geht der Vermutung vor (das beweist `Datenhaltung.feststellung_geht_vor`, nicht dieser Satz). -/
theorem frage_rechte_kind :
    entscheidungsfaehigkeit ⟨2027, 6, 10⟩ ⟨2041, 6, 9⟩ .offen = .offen ∧
    entscheidungsfaehigkeit ⟨2027, 6, 10⟩ ⟨2041, 6, 10⟩ .offen = .vermutet := by
  decide

/-- **Frage:** Ich bin nicht krankenversichert. Wer trägt die Kosten der Untersuchungen? **Antwort:** Für die ärztlichen
    Untersuchungen trägt sie der Ausgleichsfonds für Familienbeihilfen bei Personen ohne Krankenversicherung zur Gänze (§ 3 Abs 5
    EKPG); bei einer Hebammenberatung trägt er zwei Drittel, das letzte Drittel tragen die Träger der gesetzlichen
    Krankenversicherung (§ 3 Abs 7). Das Modell sagt nur, wie sich die Kosten unter Fonds und Trägern verteilen; ob die Versicherte
    oder Nichtversicherte selbst etwas zahlt (etwa bei Wahlärztinnen und Wahlärzten), sagt es nicht. -/
theorem frage_nicht_versichert :
    fondsCent .uebrige .aerztlicheUntersuchung 10000 = 10000 ∧ kvCent .uebrige .aerztlicheUntersuchung 10000 = 0 ∧
    fondsCent .uebrige .hebammenberatung 9000 = 6000 ∧ kvCent .uebrige .hebammenberatung 9000 = 3000 := by
  decide

end AustrianLawLean.Fragen.ElternKindPass
