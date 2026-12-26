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

/-- **Frage:** Ich habe erst in der 24. Schwangerschaftswoche von meiner Schwangerschaft erfahren. Muss ich die erste und die zweite
    Untersuchung nachholen? **Antwort:** Nein, wenn die Schwangerschaft erst nach der 20. Woche feststellbar war oder kein
    Anlass zu einer Untersuchung bestand und Sie das glaubhaft machen (§ 9 Abs 2 EKPUV): dann genügen die ab der Feststellung
    vorgesehenen Untersuchungen, bei Geburt in der 40. Woche die dritte bis fünfte (Fenster ab der 24. Woche). Die
    labormedizinischen Untersuchungen der Anlage A brauchen Sie trotzdem (siehe die nächste Frage). Ob die Voraussetzung
    vorliegt, ist eine Wertung; solange sie offen ist, bleibt die Antwort offen. -/
theorem frage_spaet_festgestellt :
    erforderlich { festgestelltInWoche := 24, geburtInWoche := 40, keinAnlassGlaubhaft := .ja } erste = .nein ∧
    erforderlich { festgestelltInWoche := 24, geburtInWoche := 40, keinAnlassGlaubhaft := .ja } zweite = .nein ∧
    erforderlich { festgestelltInWoche := 24, geburtInWoche := 40, keinAnlassGlaubhaft := .ja } dritte = .ja ∧
    erforderlich { festgestelltInWoche := 24, geburtInWoche := 40, keinAnlassGlaubhaft := .ja } vierte = .ja ∧
    erforderlich { festgestelltInWoche := 24, geburtInWoche := 40, keinAnlassGlaubhaft := .ja } fuenfte = .ja ∧
    erforderlich { festgestelltInWoche := 24, geburtInWoche := 40 } erste = .offen ∧
    erforderlich { festgestelltInWoche := 24, geburtInWoche := 40 } zweite = .offen := by
  decide

/-- **Frage:** Ich habe erst in der 24. Schwangerschaftswoche von der Schwangerschaft erfahren und muss die erste Untersuchung
    nicht nachholen. Kann ich dann auch die erste Laboruntersuchung weglassen? **Antwort:** Nein (§ 9 Abs 2 EKPUV nennt die
    labormedizinischen Untersuchungen der Anlage A eigens; dass damit auch die erste gemeint ist, ist die Lesart des Modells).
    Fehlt sie und ist das zu vertreten, besteht kein Anspruch in voller Höhe; konnten Sie nichts dafür, schadet es nicht
    (§ 7 Abs 3 Z 1 KBGG). Ob die neue Verordnung für Ihr Kinderbetreuungsgeld gilt, hängt vom Tag der Bestätigung und der
    Geburt ab (`EKPG.Geltung`). -/
theorem frage_labor_nachholen (n : Nachweis) (h : n.laborErsteRechtzeitig = false)
    (hw : n.laborErsteNichtZuVertreten = .nein) :
    kbgErfuellt { festgestelltInWoche := 24, geburtInWoche := 40, keinAnlassGlaubhaft := .ja } n = .nein ∧
    kbgErfuellt { festgestelltInWoche := 24, geburtInWoche := 40, keinAnlassGlaubhaft := .ja }
      { allesRechtzeitig with laborErsteRechtzeitig := false, laborErsteNichtZuVertreten := .ja } = .ja :=
  ⟨labor_erste_unentbehrlich _ n h hw, by decide⟩

/-- **Frage:** Meine Schwangerschaft wurde am 30. September 2026 ärztlich bestätigt, das Kind kommt am 28. Februar 2027. Sagt
    die Liste der Untersuchungen nach der neuen Verordnung, ob ich das Kinderbetreuungsgeld in voller Höhe bekomme?
    **Antwort:** Offen. Die neue Fassung des § 7 Abs 1 KBGG gilt nach § 50 Abs 38 KBGG nur für Bestätigungen nach dem
    30. September 2026 und für alle Geburten ab 1. März 2027; was sonst gilt, beantwortet das Modell nicht. Käme das Kind am
    1. März 2027 zur Welt, würde die neue Prüfung entscheiden. -/
theorem frage_alter_fall (v : Verlauf) (n : Nachweis) :
    untersuchungenFuerKbg (.amTag ⟨2026, 9, 30⟩) ⟨2027, 2, 28⟩ v n = .offen ∧
    untersuchungenFuerKbg (.amTag ⟨2026, 9, 30⟩) ⟨2027, 3, 1⟩ v n = kbgErfuellt v n :=
  ⟨untersuchungenFuerKbg_vor_maerz _ _ v n (by decide) (by decide), untersuchungenFuerKbg_ab_maerz _ _ v n (by decide)⟩

/-- **Frage:** Ich habe Ärztinnen und Ärzten den Zugriff auf meine Daten im elektronischen Eltern-Kind-Pass gesperrt, deshalb
    fehlen der Kasse die Nachweise. Kann ich sagen, ich hätte das nicht zu vertreten? **Antwort:** Nein: Die Verantwortung
    liegt bei Ihnen (§ 10 Abs 2 EKPG; dass das „zu vertreten“ im Sinn des § 7 Abs 3 Z 1 KBGG heißt, ist die Lesart des
    Modells). Die Bestätigungen über rechtzeitig gemachte Untersuchungen können
    Sie trotzdem nachbringen (§ 7 Abs 3 Z 2 KBGG, bis zum 18. Lebensmonat des Kindes); bei
    der medizinischen Versorgung und den Kosten dürfen Sie nicht benachteiligt werden (§ 10 Abs 1 EKPG, nicht modelliert). -/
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
