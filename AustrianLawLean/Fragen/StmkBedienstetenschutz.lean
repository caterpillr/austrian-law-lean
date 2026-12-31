import AustrianLawLean.StmkBSG.Bestellfrist
import AustrianLawLean.StmkBSG.Einwand
import AustrianLawLean.StmkBSG.Aufzeichnungen
import AustrianLawLean.StmkBSG.Sanitaer
import AustrianLawLean.StmkBSG.Kommission
import AustrianLawLean.StmkBSG.Geltungsbereich
import AustrianLawLean.StmkBSG.Abberufung
import AustrianLawLean.StmkBSG.Arbeitsplatz
import AustrianLawLean.StmkBSG.Untersuchungen
import AustrianLawLean.StmkBSG.Begehung
import AustrianLawLean.StmkBSG.Baubestand

/-!
# Fragen: Schutz der Bediensteten des Landes Steiermark und der Gemeinden bei der Arbeit

Beispielfragen an die Module in `StmkBSG` (Steiermärkisches Bedienstetenschutzgesetz 2000, Fassung am 31. Dezember 2026). Die
Antworten setzen voraus, dass das Gesetz für die Person gilt (§ 1 Abs 2) und keine abweichende Einsatzanordnung besteht.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.StmkBedienstetenschutz

open AustrianLawLean.Grundlagen
open AustrianLawLean.StmkBSG

/-- **Frage:** Sie sind Lehrerin oder Lehrer an einer öffentlichen Volksschule in der Steiermark. Gilt das Steiermärkische
Bedienstetenschutzgesetz für Sie?
    **Antwort:** Nein. Lehrer an öffentlichen Pflichtschulen sind ausgenommen (§ 1 Abs 2 Z 1 Stmk BSG). -/
theorem frage_stmk_lehrer : Geltungsbereich.erfasst ⟨2027, 2, 1⟩ true true false .nein = some .nein := by
  decide

/-- **Frage:** Ihre Gemeinde in der Steiermark will für Ihre Dienststelle mit zehn Bediensteten eine Sicherheitsvertrauensperson
bestellen. Fünf erheben binnen vier Wochen Einwände. Muss eine andere Person bestellt werden?
    **Antwort:** Ja. Mindestens die Hälfte der Bediensteten hat Einwände erhoben. Ob auch weniger Einwände genügen, sagt das
    Gesetz an dieser Stelle nicht (§ 9 Abs 1 Stmk BSG). -/
theorem frage_stmk_einwand :
    Einwand.andereBestellen ⟨2027, 2, 1⟩ 10 5 = some .ja ∧ Einwand.andereBestellen ⟨2027, 2, 1⟩ 10 4 = some .offen := by
  decide

/-- **Frage:** Sie und vier weitere der zehn Bediensteten Ihrer Dienststelle in der Steiermark verlangen, die
Sicherheitsvertrauensperson abzuberufen. Muss das geschehen?
    **Antwort:** Ja. Verlangt es mindestens die Hälfte der Bediensteten, ist abzuberufen (§ 9 Abs 3 Stmk BSG). Die Nachbesetzung muss
    binnen acht Wochen erfolgen (§ 12 der Bedienstetenschutz-Verordnung, LGBl. Nr. 35/2004). -/
theorem frage_stmk_abberufung :
    Abberufung.pflichtZurAbberufung ⟨2027, 2, 1⟩ false 10 5 = some .ja ∧
    Bestellfrist.fristgerecht ⟨2027, 3, 1⟩ ⟨2027, 4, 27⟩ = .nein := by
  decide +kernel

/-- **Frage:** In Ihrer Landesdienststelle in der Steiermark ist nach einem Dienstunfall jemand vier Kalendertage arbeitsunfähig; der Unfall
wird am 1. März 2027 aufgezeichnet.
Muss der Dienstgeber den Unfall aufzeichnen?
    **Antwort:** Ja. Mehr als drei Kalendertage Arbeitsausfall genügen, und die Aufzeichnung ist mindestens fünf Jahre
    aufzubewahren (§ 14 Stmk BSG). -/
theorem frage_stmk_aufzeichnung :
    Aufzeichnungen.aufzeichnungsPflicht ⟨2027, 3, 1⟩ true false 4 false false .offen = some .ja ∧
    Aufzeichnungen.aufzeichnungenBis ⟨2027, 3, 1⟩ = some ⟨2032, 3, 1⟩ := by
  decide +kernel

/-- **Frage:** In Ihrem Amtsgebäude in der Steiermark sind regelmäßig sechs Männer und sechs Frauen gleichzeitig anwesend. Muss
es getrennte Toiletten geben?
    **Antwort:** Ja. Ab je fünf regelmäßig gleichzeitig Anwesenden ist bei Toiletten und Waschräumen nach dem Geschlecht zu
    trennen (§ 22 Abs 3 Stmk BSG). -/
theorem frage_stmk_sanitaer : Sanitaer.geschlechtertrennung ⟨2027, 2, 1⟩ true 6 6 .ja = some .ja := by
  decide

/-- **Frage:** Sie arbeiten beim Land Steiermark und ziehen sich im Umkleideraum um. Darf dort geraucht werden?
    **Antwort:** Nein. In Umkleide- und Sanitätsräumen ist das Rauchen verboten (§ 24 Abs 2 Stmk BSG). -/
theorem frage_stmk_rauchen : Arbeitsplatz.rauchverbot ⟨2027, 2, 1⟩ .umkleideraum false = some .ja := by
  decide

/-- **Frage:** Sie arbeiten in einer steirischen Gemeinde den größten Teil des Tages am Bildschirm und sitzen seit 50 Minuten
ununterbrochen davor; die Pause wurde nicht wegen des Arbeitsablaufs verlegt. Steht Ihnen jetzt eine Pause zu?
    **Antwort:** Ja. Nach 50 Minuten ununterbrochener Bildschirmarbeit sind zehn Minuten Pause einzuhalten (§ 40 Abs 3 Z 1
    Stmk BSG). -/
theorem frage_stmk_bildschirm : Arbeitsplatz.bildschirmpause ⟨2027, 2, 1⟩ false .ja 50 false = some .zehnMinuten := by
  decide

/-- **Frage:** Beim Land Steiermark wurde bei Ihnen festgestellt, dass Sie für eine gesundheitsschädigende Tätigkeit nicht
geeignet sind. Darf man Sie damit weiter beschäftigen?
    **Antwort:** Nein. Das Verbot fällt erst weg, wenn eine Folgeuntersuchung Ihre Eignung wieder feststellt (§ 45 Abs 4
    Stmk BSG). -/
theorem frage_stmk_eignung :
    Untersuchungen.beschaeftigung ⟨2027, 2, 1⟩ .eignungspflichtig true false true = some .nichtGeeignet := by
  decide

/-- **Frage:** Eine Kommission für den Bedienstetenschutz in der Steiermark hat fünf ständige Mitglieder. Nur zwei davon sind da,
dazu zwei für den Anlassfall bestellte; alle vier stimmen dafür. Ist der Beschluss gültig?
    **Antwort:** Nein. Mindestens die Hälfte der ständigen Mitglieder muss anwesend sein (§ 57 Abs 3 Stmk BSG). -/
theorem frage_stmk_kommission : Kommission.beschlussGueltig ⟨2027, 2, 1⟩ 5 2 2 4 0 0 = some .nein := by
  decide

/-- **Frage:** Ihr Antrag auf Überprüfung ist am 15. März 2027 bei der Kommission in der Steiermark eingelangt. Ist die
Höchstfrist für das Gutachten am 16. September 2027 abgelaufen?
    **Antwort:** Ja. Die sechs Monate enden am 15. September 2027; das Gutachten soll ohne unnötigen Aufschub kommen
    (§ 53 Abs 4 Stmk BSG). -/
theorem frage_stmk_gutachten : Kommission.innerhalbSechsMonaten ⟨2027, 3, 15⟩ ⟨2027, 9, 16⟩ = some .nein := by
  decide +kernel

/-- **Frage:** Für Ihr altes Amtsgebäude in der Steiermark wäre eine bauliche Änderung an den Arbeitsräumen (kein Umbau oder Neubau des Gebäudes) unverhältnismäßig teuer, niemand ist
offenbar gefährdet. Muss der Dienstgeber gar nichts tun?
    **Antwort:** Nein. Er muss die Verbesserungen umsetzen, die mit vertretbarem Aufwand möglich sind (§ 64 Abs 1 Stmk BSG). -/
theorem frage_stmk_altbau : Baubestand.anwendung ⟨2027, 2, 1⟩ .p18 false .nein .ja = some (.ausgenommen true) := by
  decide

end AustrianLawLean.Fragen.StmkBedienstetenschutz
