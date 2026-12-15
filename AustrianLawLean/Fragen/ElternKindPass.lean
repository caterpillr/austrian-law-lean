import AustrianLawLean.EKPG.Untersuchungsprogramm
import AustrianLawLean.EKPG.Datenhaltung

/-!
# Fragen: Eltern-Kind-Pass

Beispielfragen an die Module `EKPG/Untersuchungsprogramm.lean` und `EKPG/Datenhaltung.lean`. Die Antworten gelten im Modell
(siehe Dateikopf der Module, besonders die Lesarten zu Lebenswochen, Lebensmonaten und Schwangerschaftswochen). Die Fristen
des § 7 KBGG für den Nachweis sind nicht modelliert. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.ElternKindPass

open AustrianLawLean.Grundlagen
open AustrianLawLean.EKPG.Untersuchungsprogramm
open AustrianLawLean.EKPG.Untersuchungsprogramm.Schwangerenuntersuchung
open AustrianLawLean.EKPG.Untersuchungsprogramm.Kindesuntersuchung
open AustrianLawLean.EKPG.Datenhaltung

/-- **Frage:** Mein Kind ist am 15. März 2027 geboren. Muss die erste Untersuchung des Kindes in der ersten Lebenswoche liegen?
    **Antwort:** Ja (Lebenswoche im Modell: Tag 0 bis 6 nach der Geburt): am 21. März 2027 geht es noch, am
    22. März 2027 nicht mehr. Ob eine Überschreitung für das Kinderbetreuungsgeld schadet, hängt davon ab, ob sie zu
    vertreten ist (§ 11 EKPUV; dort Wertung, im Modell offen). -/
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
    Anlass zu einer Untersuchung bestand und du das glaubhaft machst (§ 9 Abs 2 EKPUV): dann genügen die ab der Feststellung
    vorgesehenen Untersuchungen, bei Geburt in der 40. Woche die dritte bis fünfte (Fenster ab der 24. Woche); die
    labormedizinischen Untersuchungen der Anlage A, die § 9 Abs 2 EKPUV ebenfalls nennt, prüft das Modell nicht. Ob die Voraussetzung
    vorliegt, ist eine Wertung; solange sie offen ist, bleibt die Antwort offen. -/
theorem frage_spaet_festgestellt :
    erforderlich { festgestelltInWoche := 24, geburtInWoche := 40, abs2 := .ja } erste = .nein ∧
    erforderlich { festgestelltInWoche := 24, geburtInWoche := 40, abs2 := .ja } zweite = .nein ∧
    erforderlich { festgestelltInWoche := 24, geburtInWoche := 40, abs2 := .ja } dritte = .ja ∧
    erforderlich { festgestelltInWoche := 24, geburtInWoche := 40, abs2 := .ja } vierte = .ja ∧
    erforderlich { festgestelltInWoche := 24, geburtInWoche := 40, abs2 := .ja } fuenfte = .ja ∧
    erforderlich { festgestelltInWoche := 24, geburtInWoche := 40, abs2 := .offen } erste = .offen ∧
    erforderlich { festgestelltInWoche := 24, geburtInWoche := 40, abs2 := .offen } zweite = .offen := by
  decide

/-- **Frage:** Ist der elektronische Eltern-Kind-Pass meiner Tochter, geboren am 15. März 2027, am 23. Mai 2032 noch offen?
    **Antwort:** Ja, noch bis einschließlich 23. Mai 2032. Er wird zehn Tage nach dem Ende des Zeitraums geschlossen, in dem die neunte
    Kindesuntersuchung vorgenommen werden kann (Ende des 62. Lebensmonats am 14. Mai 2032), im Modell am 24. Mai 2032 (§ 4
    Abs 7 EKPG). Die Daten werden 30 Jahre nach diesem Zeitraum gelöscht. -/
theorem frage_ekp_kind :
    kindEkpOffen ⟨2027, 3, 15⟩ ⟨2032, 5, 23⟩ = true ∧ kindEkpOffen ⟨2027, 3, 15⟩ ⟨2032, 5, 24⟩ = false := by
  decide +kernel

/-- **Frage:** Mein Sohn ist am 10. Juni 2027 geboren. Er hat einen elektronischen Eltern-Kind-Pass. Darf er seine Rechte am elektronischen Eltern-Kind-Pass selbst
    wahrnehmen? **Antwort:** Offen bis zu seinem 14. Geburtstag am 10. Juni 2041 (§ 9 Abs 1 EKPG: es kommt auf die
    Entscheidungsfähigkeit an); ab dem 10. Juni 2041 wird sie im Zweifel vermutet (§ 9 Abs 2 EKPG). Ein festgestelltes Nein
    (etwa nach § 24 Abs 2 ABGB) geht der Vermutung vor (das beweist `Datenhaltung.feststellung_geht_vor`, nicht dieser Satz). -/
theorem frage_rechte_kind :
    entscheidungsfaehigkeit ⟨2027, 6, 10⟩ ⟨2041, 6, 9⟩ .offen = .offen ∧
    entscheidungsfaehigkeit ⟨2027, 6, 10⟩ ⟨2041, 6, 10⟩ .offen = .vermutet := by
  decide

/-- **Frage:** Ich bin nicht krankenversichert. Zahle ich etwas für die Untersuchungen? **Antwort:** Nein, nicht
    für die ärztlichen Untersuchungen: Der Ausgleichsfonds für Familienbeihilfen trägt die Kosten für Personen ohne
    Krankenversicherung zur Gänze (§ 3 Abs 5 EKPG); bei einer Hebammenberatung nur zu zwei Dritteln, den Rest trägt der Träger
    (§ 3 Abs 7). Das Modell sagt nur, wie sich die Kosten unter Fonds und Trägern verteilen; ob die Versicherte oder
    Nichtversicherte selbst etwas zahlt (etwa bei Wahlärztinnen und Wahlärzten), sagt es nicht. Bei der Hebammenberatung
    trägt das letzte Drittel der Träger, nicht die Schwangere. -/
theorem frage_nicht_versichert :
    fondsCent .uebrige .aerztlicheUntersuchung 10000 = 10000 ∧ kvCent .uebrige .aerztlicheUntersuchung 10000 = 0 ∧
    fondsCent .uebrige .hebammenberatung 9000 = 6000 ∧ kvCent .uebrige .hebammenberatung 9000 = 3000 := by
  decide

end AustrianLawLean.Fragen.ElternKindPass
