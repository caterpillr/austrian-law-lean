import AustrianLawLean.KtnVAG.Betrieb
import AustrianLawLean.NOeVAG.Betrieb
import AustrianLawLean.StmkVAG.Betrieb

/-!
# Fragen: Stätten, Überwachung und Strafen nach den Veranstaltungsgesetzen von Kärnten, Niederösterreich und der Steiermark

Beispielfragen an die Module `Betrieb` in `KtnVAG`, `NOeVAG` und `StmkVAG`. Die Antworten gelten im Modell (siehe die
Dateiköpfe) für öffentliche Veranstaltungen, auf die das jeweilige Gesetz anwendbar ist, zum heutigen Stand
(26. Dezember 2026). Alle Zahlen sind erfunden. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.VeranstaltungsBetrieb

open AustrianLawLean.Grundlagen (Datum)

/-- **Frage:** Ich betreibe in Kärnten ein Gasthaus und will dort ein kleines Konzert veranstalten, das nicht mehr Vorkehrungen
braucht als mein normaler Betrieb. Brauche ich für den Raum eine Veranstaltungsstättengenehmigung?
    **Antwort:** Nein: Räume gewerberechtlich bewilligter Gastgewerbebetriebe sind ausgenommen, solange die Veranstaltung nicht
    über den Rahmen des regelmäßigen Betriebs hinausgeht (§ 9 Abs 3 lit b K-VAG 2010). Veranstaltungseinrichtungen (etwa eine
    Tribüne) sind davon nicht erfasst. Ob die Veranstaltung selbst eine
    Bewilligung braucht, ist eine andere Frage. -/
theorem frage_ktn_gasthaus :
    KtnVAG.Betrieb.genehmigungNoetig ⟨false, false, false, true, true, false, false⟩ ⟨2026, 12, 26⟩ = some .nein := by
  decide

/-- **Frage:** Ich habe in Kärnten angefangen, eine Veranstaltung ohne die nötige Bewilligung durchzuführen; die Behörde hat
sie verhindert, bevor sie stattfand. Kann ich trotzdem bestraft werden?
    **Antwort:** Ja, wenn ich vorsätzlich gehandelt habe (§ 8 Abs 1 VStG): § 30 Abs 3 K-VAG 2010 erklärt den Versuch für strafbar, mit
    Geldstrafe bis 7 260 Euro. Wer die Ausführung
    aus freien Stücken aufgibt, wird nach § 8 Abs 2 VStG nicht wegen Versuchs bestraft. Annahme: Die Tat ist weder
    gerichtlich strafbar noch anderswo strenger bedroht. -/
theorem frage_ktn_versuch :
    KtnVAG.Betrieb.strafbar30 ⟨false, true, false, false⟩ ⟨2026, 12, 26⟩ = some (.uebertretung 726000) := by
  decide

/-- **Frage:** In Niederösterreich nenne ich auf dem Plakat bei unserem Verein (juristische Person) Bezeichnung, Sitz und die
Namen der Vertreter, aber nicht deren Wohnsitz. Fehlt etwas?
    **Antwort:** Nein: Seit 1. Jänner 2026 verlangt § 9 NÖ Veranstaltungsgesetz den Wohnsitz der Vertreter nicht mehr. Für
    eine Ankündigung aus 2025 hätte er noch gefehlt. -/
theorem frage_noe_plakat :
    NOeVAG.Betrieb.ankuendigungAm ⟨false, false, true, true, true, false⟩ ⟨2026, 12, 26⟩ = some true := by
  decide

/-- **Frage:** Meine Ansprechperson für ein Fest in Niederösterreich ist krank. Kann ich sie noch am Morgen des Festtages durch
Mitteilung an die Behörde austauschen?
    **Antwort:** Nein: Der Tausch durch Mitteilung geht bis zu einem Tag vor Beginn (§ 5 Z 3 NÖ Veranstaltungsgesetz). Am
    Festtag selbst muss der Veranstalter oder die genannte Person anwesend sein (§ 3 Abs 3). -/
theorem frage_noe_tausch :
    NOeVAG.Betrieb.wechselRechtzeitig ⟨2027, 6, 12⟩ ⟨2027, 6, 12⟩ = some false := by
  decide

/-- **Frage:** Unsere Halle in Niederösterreich liegt in einer Gemeinde und fasst gleichzeitig 3 200 Besucher. Bewilligt die
Gemeinde die Betriebsstätte?
    **Antwort:** Nein: Über 3 000 gleichzeitige Besucher ist die Bezirksverwaltungsbehörde zuständig (§ 10 Abs 3 Z 2 lit b NÖ
    Veranstaltungsgesetz), solange kein Fall der Landesregierung vorliegt. -/
theorem frage_noe_halle :
    NOeVAG.Betrieb.staetteBehoerde ⟨false, false, 3200, false, false, false, false, false⟩ ⟨2026, 12, 26⟩ =
      some .bezirksverwaltungsbehoerde := by
  decide

/-- **Frage:** Wir haben in der Steiermark ohne Bewilligung eine wesentliche Änderung an unserer bewilligten Halle
vorgenommen. Kann uns die Behörde deshalb eine Veranstaltung mit Bescheid untersagen (bei sonst bewilligter und gemeldeter
Veranstaltung)?
    Vorausgesetzt, die Veranstaltung selbst bleibt von der Bewilligung umfasst.
    **Antwort:** Nein: § 14 Abs 4 nennt die unbewilligte Änderung nicht, so auch LVwG Steiermark 43.19-6636/2022-21. Sie ist
    aber für den Verfügungsberechtigten über die Stätte nach § 29 Abs 1 Z 15 strafbar. Bei Verstößen oder unmittelbarer Gefahr greifen § 14 Abs 5 und 6
    (Behebungsauftrag, Abbruch); ein Betriebsverbot kommt aus den Gründen des § 21 Abs 4 in Betracht. -/
theorem frage_stmk_aenderung :
    StmkVAG.Betrieb.untersagungPflicht ⟨false, false, false, false, false, true⟩ ⟨2026, 12, 26⟩ = some false := by
  decide

/-- **Frage:** Unsere Motorsportanlage in der Steiermark hält alle Höchstwerte des § 16 Abs 2 ein. Ist die Lärmbelästigung
damit zumutbar?
    **Antwort:** Offen. Überschreitet ein Wert, ist sie jedenfalls unzumutbar. Darunter entscheidet die Behörde nach § 15 Abs 7
    und § 16 Abs 1 (volkswirtschaftlicher Nutzen, Tradition, Nutzungszeiten u. a.); bei Stätten nach § 17 Abs 1 (auf
    öffentlichem Gut, oder beim Inkrafttreten am 1. November 2012 genutzt mit über 10 000 Personen; Kriterien überwiegend
    nachgewiesen) zählt § 15 Abs 7 Z 1 lit d nicht. -/
theorem frage_stmk_laerm :
    StmkVAG.Betrieb.laermUnzumutbar true ⟨640, 1100, 790, 10⟩ ⟨2026, 12, 26⟩ = some .offen := by
  decide

/-- **Frage:** Der Inhaber einer bewilligten Veranstaltungsstätte in der Steiermark ist gestorben. Ist die Bewilligung damit
erloschen?
    **Antwort:** Nein: Die Stättenbewilligung erlischt nach § 22 Abs 2 durch Fristablauf oder Verzicht; der Wechsel des Inhabers berührt die
    Bescheide nicht und ist der Behörde unverzüglich zu melden (Abs 1). -/
theorem frage_stmk_tod :
    StmkVAG.Betrieb.staettenberechtigungErloschen ⟨false, false, true⟩ ⟨2026, 12, 26⟩ = some false := by
  decide

end AustrianLawLean.Fragen.VeranstaltungsBetrieb
