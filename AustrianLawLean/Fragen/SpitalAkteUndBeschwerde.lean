import AustrianLawLean.DSGVO.Betroffenenrechte
import AustrianLawLean.KAKuG.Arzneimittel
import AustrianLawLean.KAKuG.Krankenakte
import AustrianLawLean.KAKuG.OeffentlicheSpitaeler
import AustrianLawLean.KAKuG.VerwaltungUndKontrolle

/-!
# Fragen: Krankenakte, Sonderklasse und Beschwerde im Spital

Fragen von Patienten, Angehörigen und Betreibern in Österreich zu Krankengeschichte, Schweigepflicht, Sonderklasse, Medikamenten, Beschwerden und Bewilligung eines Spitals (§§ 9 bis 21 KAKuG). Die Antworten gelten im Modell, Einzelheiten stehen in den Modulen unter `KAKuG/`. Das KAKuG ist ein Grundsatzgesetz. Im Einzelfall gilt das Krankenanstaltengesetz des Landes. Helfen kann in Österreich die Patientenanwaltschaft des Landes.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.SpitalAkteUndBeschwerde

/-! ## Für Patienten und Angehörige -/

open KAKuG.Krankenakte in
/-- **Frage:** Bekomme ich in Österreich eine Kopie meiner Krankengeschichte vom Spital? **Antwort:** Ja, Sie dürfen die Krankengeschichte einsehen und Kopien bekommen (§ 10 Abs 1 Z 4a KAKuG). Die erste Kopie kostet nichts (Art 15 Abs 3 DSGVO). Aufheben muss das Spital die Krankengeschichte mindestens 30 Jahre. Für Röntgenbilder, Videos und ambulante Unterlagen kann Ihr Land weniger vorsehen, aber nie unter zehn Jahren. Das gibt der Bund den Ländern vor, maßgeblich ist das Gesetz Ihres Landes. -/
theorem frage_eigene_krankengeschichte :
    kopieGeben .patient = .ja ∧ DSGVO.Betroffenenrechte.kosten false = .unentgeltlich ∧ KAKuG.Krankengeschichte.fristZulaessig .krankengeschichte 29 = false ∧
    [KAKuG.Krankengeschichte.Bestandteil.ambulanteBehandlung, .bestandteilOhneDauerhafteBeweiskraft].all (fun b => KAKuG.Krankengeschichte.fristZulaessig b 10 && !KAKuG.Krankengeschichte.fristZulaessig b 9) = true := by decide

open KAKuG.Krankenakte in
/-- **Frage:** Mein Vater liegt in Österreich im Spital. Bekomme ich seine Krankengeschichte? **Antwort:** Ein eigenes Recht darauf gibt Ihnen das KAKuG nicht. Es nennt den Patienten selbst, behandelnde Ärzte und Spitäler, Gerichte, Behörden, Sozialversicherung und Gesundheitsfonds (§ 10 Abs 1 Z 4 und 4a). Fragen Sie im Spital, ob eine Vollmacht Ihres Vaters genügt. Das gibt der Bund den Ländern vor, maßgeblich ist das Gesetz Ihres Landes. -/
theorem frage_angehoerige_kopie :
    kopieGeben .andere = .offen ∧ kopieGeben .patient = .ja := by decide

open KAKuG.Krankenakte in
/-- **Frage:** Darf eine Pflegerin in Österreich ihren Freunden erzählen, dass ich im Spital war? **Antwort:** Nein. Alle Beschäftigten müssen über Ihre Gesundheit und Ihre persönlichen Verhältnisse schweigen, wenn sie davon bei der Arbeit erfahren haben (§ 9 Abs 1 KAKuG oder die eigenen Berufsregeln). Ausnahmen gibt es nach den Berufsregeln und bei einem öffentlichen Interesse. Das gibt der Bund den Ländern vor, maßgeblich ist das Gesetz Ihres Landes. -/
theorem frage_personal_erzaehlt_weiter :
    mussSchweigen .beschaeftigt true .gesundheit = .ja ∧ mussSchweigen .beschaeftigt true .verhaeltnisse = .ja ∧ KAKuG.Krankengeschichte.geheimhaltung false false = .gilt := by decide

open KAKuG.Krankenakte in
/-- **Frage:** Steht in Österreich in meiner Krankengeschichte, was ich der Psychotherapeutin im Spital anvertraut habe? **Antwort:** Nein, solche Geheimnisse dürfen nicht hinein (§ 10 Abs 4 KAKuG). Das gilt auch für Psychologen und für Hilfspersonen. Dass Sie betreut wurden, muss aber in der Krankengeschichte stehen (Abs 1 Z 2). Das gibt der Bund den Ländern vor, maßgeblich ist das Gesetz Ihres Landes. -/
theorem frage_therapie_in_der_akte :
    aufzeichnen .anvertrautInDerTherapie = .nein ∧ KAKuG.Krankengeschichte.Pflichtinhalt.alle.contains .sonstigeLeistungenWieMedizinischTechnische = true := by decide

open KAKuG.OeffentlicheSpitaeler in
/-- **Frage:** Werde ich in Österreich in der Sonderklasse medizinisch besser behandelt? **Antwort:** Nein, jedenfalls nicht in öffentlichen und gemeinnützigen Spitälern. Für Behandlung und Pflege zählt dort nur der Gesundheitszustand (§ 16 Abs 1 lit d KAKuG). Besser sein dürfen Zimmer und Essen. Das gibt der Bund den Ländern vor, maßgeblich ist das Gesetz Ihres Landes. -/
theorem frage_sonderklasse :
    sonderklasseDarfBesserSein .behandlung = false ∧ sonderklasseDarfBesserSein .pflege = false ∧ sonderklasseDarfBesserSein .unterbringung = true ∧ sonderklasseDarfBesserSein .verpflegung = true := by decide

open KAKuG.Arzneimittel in
/-- **Frage:** Das Spital in Österreich sagt, mein Medikament steht nicht auf seiner Liste. Kann ich es trotzdem bekommen? **Antwort:** Ja, wenn es bei Ihnen medizinisch notwendig ist. Das Spital muss die Abweichung nur nachträglich seiner Arzneimittelkommission begründen (§ 19a Abs 5 KAKuG). Gibt es ein gleichwertiges günstigeres Mittel, soll es dieses nehmen (Abs 4). Das gibt der Bund den Ländern vor, maßgeblich ist das Gesetz Ihres Landes. -/
theorem frage_medikament_nicht_auf_der_liste :
    verwendung false .ja = .mitBegruendung ∧ verwendung false .nein = .listeStehtEntgegen ∧ guenstigeresNehmen .ja = .ja := by decide

open KAKuG.VerwaltungUndKontrolle in
/-- **Frage:** Wo kann ich mich in Österreich über ein Spital beschweren? **Antwort:** Bei der Patientenanwaltschaft oder Patientenvertretung Ihres Landes. Jedes Land muss für eine unabhängige Stelle sorgen, die Beschwerden prüft und auf Wunsch Ihre Interessen wahrnimmt (§ 11e KAKuG). Das gibt der Bund den Ländern vor, maßgeblich ist das Gesetz Ihres Landes. -/
theorem frage_beschwerde_ueber_das_spital :
    angebotVerlangt .nein .patientenvertretung = .ja := by decide

/-! ## Für Ärzte und Betreiber -/

open KAKuG.VerwaltungUndKontrolle in
/-- **Frage:** Kann unser Ambulatorium in Österreich die Bewilligung wieder verlieren? **Antwort:** Ja. Fällt eine Voraussetzung weg, muss die Behörde die Bewilligung ändern oder zurücknehmen (§ 12 Abs 1 und 2 KAKuG), Ihr Land kann aber vorher eine Frist zur Behebung vorsehen (Abs 4). Bei anderen schweren Mängeln kann sie die Betriebsbewilligung zurücknehmen, wenn Sie die Mängel trotz Aufforderung nicht fristgerecht beheben (Abs 3). Ein Mitbewerber hat kein Recht darauf (VwGH Ra 2020/11/0117). Das gibt der Bund den Ländern vor, maßgeblich ist das Gesetz Ihres Landes. -/
theorem frage_bewilligung_weg :
    folge false .betrieb .voraussetzungWeggefallen = .muss ∧ folge true .betrieb .voraussetzungWeggefallen = .fristAbwarten ∧ folge false .betrieb (.schwererMangel true) = .kann ∧ folge false .betrieb (.schwererMangel false) = .nichtVorgesehen := by decide

open KAKuG.VerwaltungUndKontrolle in
/-- **Frage:** Darf unsere Privatklinik in Österreich Werbung machen? **Antwort:** Ja, aber nicht mit unwahren oder unsachlichen Informationen (§ 13 Abs 1 KAKuG). Das gilt auch, wenn eine Agentur für Sie wirbt. Für die Ärzte selbst gelten daneben eigene Werberegeln. Das gibt der Bund den Ländern vor, maßgeblich ist das Gesetz Ihres Landes. -/
theorem frage_werbung_fuer_die_klinik :
    informationVerboten .nein .nein = .nein ∧ informationVerboten .ja .nein = .ja ∧ informationVerboten .nein .ja = .ja := by decide

open KAKuG.OeffentlicheSpitaeler in
/-- **Frage:** Muss ein öffentliches Spital in Österreich die Stelle eines Primararztes ausschreiben? **Antwort:** Ja, ebenso die Stellen von Konsiliarärzten und die Leitung der Anstaltsapotheke (§ 21 Abs 1 KAKuG). Ausgenommen sind Stellen, die nach Hochschulrecht besetzt werden. Das gibt der Bund den Ländern vor, maßgeblich ist das Gesetz Ihres Landes. -/
theorem frage_primar_ausschreiben :
    ausschreiben false .aerztlicheLeitung = .ja ∧ ausschreiben false .konsiliararzt = .ja ∧ ausschreiben false .apothekenleitung = .ja ∧ ausschreiben true .aerztlicheLeitung = .nein := by decide

end AustrianLawLean.Fragen.SpitalAkteUndBeschwerde
