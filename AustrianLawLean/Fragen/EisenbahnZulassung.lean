import AustrianLawLean.EisbG.Bahnarten
import AustrianLawLean.EisbG.Zustaendigkeit
import AustrianLawLean.EisbG.Konzession
import AustrianLawLean.EisbG.Verkehrsgenehmigung
import AustrianLawLean.EisbG.Unternehmensrechte
import AustrianLawLean.EisbG.NichtOeffentlich

/-!
# Fragen: Eisenbahn: Zulassung, Nachbarn und Fahrgäste

Fragen an die Module zu den §§ 1 bis 18d Eisenbahngesetz 1957. Die Daten sind Beispiele. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.EisenbahnZulassung

open AustrianLawLean.Grundlagen
open AustrianLawLean.EisbG

/-! ## Welche Bahn ist das? -/

/-- **Frage:** Sie wollen in Österreich auf Ihrem Grund eine kleine Bahn bauen, auf der Besucher mitfahren. Sie ist an keine andere Bahn angeschlossen und für keinen Güterverkehr bestimmt. Können Sie sie als nicht-öffentliche Bahn nach § 17 genehmigen lassen? **Antwort:** Nein. § 17 erfasst nur Anschluss- und Materialbahnen (VwGH Ro 2021/03/0031 zur „Museumsbahn“). Ob Ihre Bahn eine öffentliche ist, für die eine Konzession nötig wäre, oder gar nicht unter das Eisenbahngesetz fällt, ist eine andere Frage. Bahnen ohne besondere Herstellung des Unterbaues (Feldbahnen) sind ganz ausgenommen (§ 8 Abs 2). Fragen Sie vor dem Bau beim Landeshauptmann an. -/
theorem frage_parkbahn :
    NichtOeffentlich.genehmigungsfaehigNachParagraph17 .nein .nein = .nein ∧
    Bahnarten.gesetzAnwendbar .materialbahn false false true = false := by decide

/-! ## Wer ist zuständig? -/

/-- **Frage:** Sie wollen in Österreich eine Straßenbahn von Ihrer Stadt in die Nachbargemeinde eines anderen Bundeslandes bauen. Entscheidet über Ihre Konzession das Verkehrsministerium? **Antwort:** Nein. Für Straßenbahnen ist der Landeshauptmann zuständig (§ 12 Abs 1 EisbG). Führt die Bahn über die Landesgrenze, ist es der Landeshauptmann des Landes, in dem Sie Ihren Sitz haben (Abs 1a). Stellen Sie den Antrag dort, mit Darstellung, Kostenvoranschlag, Wirtschaftlichkeitsrechnung, Bauentwurf und Betriebsprogramm (§ 14a). -/
theorem frage_strassenbahn_zustaendig :
    Zustaendigkeit.sachlich false none .strassenbahn .konzession false false = .landeshauptmann ∧
    Zustaendigkeit.oertlich (.strassenbahnBundeslandUeberschreitend .konzession) (some .wien) = .landeshauptmannVon .wien := by decide

/-! ## Verlängerung der Konzession -/

/-- **Frage:** Die Konzession Ihrer österreichischen Bahn läuft am 29. Dezember 2028 ab, und Sie haben die Verlängerung am 29. Juni 2028 beantragt. Darf Ihre Bahn weiterfahren, wenn bis Anfang Oktober nichts entschieden ist? **Antwort:** Ja. Wird über einen rechtzeitigen Antrag nicht spätestens drei Monate vor Ablauf entschieden, gilt die Konzession als um ein Jahr verlängert (§ 14d EisbG), also bis 29. Dezember 2029. Für die Zeit danach brauchen Sie weiter eine Entscheidung. Ein Antrag erst nach der Sechsmonatsgrenze löst diese Verlängerung nicht aus. -/
theorem frage_konzession_verlaengerung :
    Konzession.verlaengerungsstand ⟨2028, 12, 29⟩ ⟨2028, 6, 29⟩ none ⟨2028, 10, 2⟩ = .fingiertBis ⟨2029, 12, 29⟩ ∧
    Konzession.verlaengerungsstand ⟨2028, 12, 29⟩ ⟨2028, 7, 3⟩ none ⟨2028, 10, 2⟩ = .verspaetet := by decide +kernel

/-! ## Eigentümer neben der Bahn -/

/-- **Frage:** Eine österreichische Bahn will an Ihrer Hausmauer eine Halterung für die Oberleitung anbringen, die für den Betrieb nötig ist und Ihr Wohnen kaum stört. Müssen Sie das ohne Entschädigung hinnehmen? **Antwort:** Ja, wenn die bestimmungsgemäße Benützung des Gebäudes nicht erheblich beeinträchtigt wird (§ 18c EisbG). Bei erheblicher Beeinträchtigung trägt § 18c den Anspruch nicht; dann kommt eine Enteignung mit Entschädigung in Betracht (§ 18b). Hängt das Verfahren eines Gerichts oder einer anderen Behörde davon ab, ob die Beeinträchtigung erheblich ist, holt es zuerst die Entscheidung des Ministeriums ein (§ 11 lit e). -/
theorem frage_halterung :
    Unternehmensrechte.duldung true .ja .nein = .dulden ∧ Unternehmensrechte.duldung true .ja .ja = .nichtNach18c ∧
    Bahnarten.ministerEntscheidungEinholen .erheblicheBeeintraechtigung true false = true := by decide

/-! ## Zugausfall -/

/-- **Frage:** Wegen einer Störung fällt Ihr Zug in Österreich aus. Muss die Bahn nach dem Eisenbahngesetz einen Ersatzbus schicken? **Antwort:** Offen. § 18d erlaubt dem Verkehrsunternehmen bei vorübergehenden Störungen oder Einstellung aus Sicherheitsgründen, mit Bussen zu fahren, verpflichtet es dazu aber nicht. Ob Sie Anspruch auf Beförderung oder Entschädigung haben, richtet sich nach den Fahrgastrechten und den Beförderungsbedingungen. Wenden Sie sich an das Unternehmen, bei Streit an die Schlichtungsstelle (apf). -/
theorem frage_ersatzbus :
    Unternehmensrechte.ersatzverkehrErlaubt true true .voruebergehendeStoerung = .ja ∧
    Unternehmensrechte.ersatzverkehrErlaubt true true .anderes = .offen := by decide

/-! ## Verkehrsgenehmigung und Vorstrafe -/

/-- **Frage:** Sie wollen in Österreich mit Ihrer GmbH Güterzüge fahren, und Ihr Geschäftsführer ist wegen einer vorsätzlichen Tat rechtskräftig zu dreizehn Monaten Haft verurteilt, die Verurteilung ist nicht getilgt. Bekommt Ihre GmbH die Verkehrsgenehmigung? **Antwort:** Nein, nicht solange die Verurteilung weder getilgt ist noch der Auskunftsbeschränkung unterliegt (§ 15c Z 1 EisbG). Genau zwölf Monate hätten diesen Grund noch nicht erfüllt. Lassen Sie vor dem Antrag den Strafregisterstand prüfen und einen unbelasteten Geschäftsführer bestellen. Die übrigen Voraussetzungen, etwa Versicherung und Finanzen, müssen ebenfalls erfüllt sein (§ 15b). -/
theorem frage_vorstrafe :
    Verkehrsgenehmigung.genehmigungZuErteilen (Verkehrsgenehmigung.bedenken true [(.vertreter, .urteil true true 13 0 false false)] .nein) .ja .ja .ja = .nein ∧
    Verkehrsgenehmigung.bedenken true [(.vertreter, .urteil true true 12 0 false false)] .nein = .nein ∧
    Verkehrsgenehmigung.genehmigungZuErteilen .nein .ja .ja .ja = .ja := by decide

end AustrianLawLean.Fragen.EisenbahnZulassung
