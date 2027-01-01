import AustrianLawLean.SprengmG.Fristen
import AustrianLawLean.SprengmG.Kleinmenge
import AustrianLawLean.SprengmG.Lager
import AustrianLawLean.SprengmG.Verantwortliche

/-!
# Fragen: Sprengmittel – Erben, Fund, Lager, Verzeichnisse und Verantwortliche

Beispielfragen an die Module `SprengmG.Fristen`, `SprengmG.Kleinmenge`, `SprengmG.Lager` und `SprengmG.Verantwortliche`. Die Antworten gelten für
Österreich; die Daten und Tatfragen sind als Annahme gesetzt.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.SprengmittelFristen

open AustrianLawLean.SprengmG.Fristen AustrianLawLean.SprengmG.Lager AustrianLawLean.SprengmG.Verantwortliche
  AustrianLawLean.SprengmG.Kleinmenge
open AustrianLawLean.Grundlagen.Wertung

/-- **Frage:** Sie haben in Österreich Sprengmittel geerbt (Eigentumserwerb am 2. März 2026), sie sind in Ihrer Obhut, und Sie haben noch keinen Schein. Genügt es, wenn Sie bis 30. März 2026 den Sprengmittelschein beantragen?
    **Antwort:** Nein, allein genügt das nicht: Zeigen Sie die Sprengmittel zuerst sofort (unverzüglich) der Behörde an (§ 6 Abs 1 Sprengmittelgesetz 2010). Dann haben Sie vier Wochen ab dem Eigentumserwerb, um den Schein zu beantragen oder die Sprengmittel einem Berechtigten zu überlassen, und der Antrag am 30. März wahrt diese Frist. Versäumen Sie die Anzeige, droht eine Geldstrafe bis 3 600 Euro oder Freiheitsstrafe bis sechs Wochen (§ 44). Wird der Antrag abgewiesen, müssen Sie die Sprengmittel binnen vier Wochen ab Rechtskraft abgeben, und ohne diese Nachlassregel dürfen Sie Sprengmittel nur mit Bewilligung besitzen (§§ 6, 22). -/
theorem frage_sprengm_erbe_antrag :
    (erbfall .ja .ja .nein ⟨2026, 3, 2⟩ (some ⟨2026, 3, 30⟩) none ⟨2026, 5, 1⟩ .nein).map Erbfall.pflichtgemaess =
        some .nein ∧
      (erbfall .ja .ja .ja ⟨2026, 3, 2⟩ (some ⟨2026, 3, 30⟩) none ⟨2026, 5, 1⟩ .nein).map Erbfall.pflichtgemaess =
        some .ja ∧
      nachRechtskraft ⟨2026, 6, 1⟩ none ⟨2026, 6, 30⟩ = some .sicherstellen := by decide +kernel

/-- **Frage:** Seit 2. März 2026 gehören Ihnen in Österreich geerbte Sprengmittel. Sie haben sie sofort angezeigt, aber keinen Schein, und Sie haben weder einen Schein beantragt noch die Sprengmittel jemandem überlassen. Muss die Behörde am 31. März 2026 einschreiten?
    **Antwort:** Ja, die Frist von vier Wochen ist vorbei, und die Behörde muss die Sprengmittel sicherstellen (§ 6 Abs 3 Sprengmittelgesetz 2010). Sonst dürfen Sie Sprengmittel nur mit Bewilligung besitzen (§ 22). -/
theorem frage_sprengm_erbe_versaeumt :
    (erbfall .ja .ja .ja ⟨2026, 3, 2⟩ none none ⟨2026, 3, 31⟩ .nein).map Erbfall.frist = some .sicherstellen := by
  decide +kernel

/-- **Frage:** Sie haben in Österreich Sprengstoff gefunden, der offenbar niemandem gehört. Was müssen Sie tun?
    **Antwort:** Verständigen Sie sofort die nächste Sicherheitsdienststelle (etwa die Polizei); sie stellt den Fund sicher (§ 8 Abs 1 Sprengmittelgesetz 2010). Wer das unterlässt, dem droht eine Geldstrafe bis 3 600 Euro oder Freiheitsstrafe bis sechs Wochen (§ 44). Behalten dürfen Sie ihn nicht, denn Sprengmittel darf nur besitzen, wer eine Bewilligung hat (§ 22). Findet sich binnen sechs Monaten kein Berechtigter, gehört der Fund dem Bund (§ 8 Abs 2). Für Kriegsmaterial, Waffen und Feuerwerk gelten andere Gesetze. -/
theorem frage_sprengm_gefunden :
    fundVerstaendigung .ja .ja .nein = .verletzt ∧
      eigentumBundNachFund ⟨2026, 3, 2⟩ none .nein ⟨2026, 9, 3⟩ = some .ja := by decide +kernel

/-- **Frage:** Die Polizei hat bei Ihnen in Österreich wegen Gefahr im Verzug Sprengmittel sichergestellt, die Behörde entzieht Ihnen die Bewilligung aber nicht. Bekommen Sie die Sprengmittel zurück?
    **Antwort:** Ja, die Behörde hat sie wieder auszufolgen (§ 40 Abs 3 Sprengmittelgesetz 2010). Anders ist es, wenn sie nach einer Verwaltungsübertretung für verfallen erklärt werden (§ 41). Besitzen dürfen Sie sie nur mit Ihrer Bewilligung (§ 22). -/
theorem frage_sprengm_zurueck : verbleib .nichtEntzogen none ⟨2026, 3, 1⟩ = some .zurueck := by decide

/-- **Frage:** Ihre Bewilligung für Sprengmittel wurde in Österreich entzogen, und der Bescheid ist seit 2. März 2026 rechtskräftig. Dürfen Sie die Sprengmittel bis zum 30. März 2026 einfach behalten und danach noch an eine berechtigte Person weitergeben?
    **Antwort:** Nein, übergeben müssen Sie sie binnen vier Wochen ab Rechtskraft; geschieht das erst am 31. März, werden sie sichergestellt (§ 42 Abs 2 Sprengmittelgesetz 2010). Ohne Bewilligung dürfen Sie Sprengmittel grundsätzlich nicht besitzen (§ 22). -/
theorem frage_sprengm_entzogen :
    nachRechtskraft ⟨2026, 3, 2⟩ (some (⟨2026, 3, 31⟩, .ja)) ⟨2026, 5, 1⟩ = some .sicherstellen := by
  decide +kernel

/-- **Frage:** Dürfen Sie in Österreich 11 Kilogramm Sprengstoff außerhalb eines bewilligten Lagers aufbewahren?
    **Antwort:** Nein. Auch bis zehn Kilogramm dürfen Sie Sprengstoff nur mit Bewilligung besitzen und nur in einem geeigneten Raum (nicht in Wohnräumen oder am Dachboden) in einem versperrten Behältnis aufbewahren (§§ 22, 34 Sprengmittelgesetz 2010, § 23 Sprengmittellagerverordnung). Wer nicht sorgfältig oder nicht in bewilligten Lagern lagert, dem droht eine Geldstrafe bis 3 600 Euro oder Freiheitsstrafe bis sechs Wochen (§ 44). Ausgenommen vom Gesetz sind etwa Gebietskörperschaften und Lager nach dem Mineralrohstoffgesetz oder dem Munitionslagergesetz (§ 2). -/
theorem frage_sprengm_elf_kilo :
    lagerung .nein 11000 = .verboten ∧ kleinmengeErlaubt { musterErfuellt with gramm := 11000 } = .nein ∧
      kleinmengeErlaubt { musterErfuellt with berechtigt := .nein } = .nein := by decide +kernel

/-- **Frage:** Sie haben in Österreich einen Sprengmittelschein und wollen fünf Kilogramm Sprengstoff in einem Kellerraum außerhalb eines bewilligten Lagers aufbewahren. Was muss dafür erfüllt sein?
    **Antwort:** Der Keller darf nicht dem dauernden Aufenthalt dienen, nicht allgemein zugänglich und nicht brandgefährdet sein und muss trocken, frostsicher und höchstens 50 Grad warm sein; Sie brauchen ein versperrtes Behältnis, Löschhilfen und Schutz vor unbefugtem Zugriff (§ 23 Sprengmittellagerverordnung). Angebrochene Packungen sind zu schützen, Zünder nur in der Originalverpackung des Herstellers zu lagern. Im Raum ist Rauchen und Feuer verboten, und am Eingang muss eine Hinweistafel hängen. Ihr Schein muss Art und Menge decken, und insgesamt dürfen es höchstens zehn Kilogramm sein (§§ 22, 34 Sprengmittelgesetz 2010). Erlaubt ist es nur, wenn alles zutrifft. -/
theorem frage_sprengm_kleinmenge_keller :
    kleinmengeErlaubt { musterErfuellt with gramm := 5000 } = .ja ∧
      kleinmengeErlaubt { musterErfuellt with gramm := 5000, trockenFrostsicherBis50Grad := .nein } = .nein := by
  decide +kernel

/-- **Frage:** Sie führen in Österreich Verzeichnisse über Sprengmittel und Ihr letzter Eintrag ist vom 2. März 2016. Müssen Sie sie am 1. März 2026 noch aufbewahren, wenn Ihr Gewerbe nicht beendet ist?
    **Antwort:** Ja, mindestens zehn Jahre ab dem letzten Eintrag (§ 33 Abs 4 Sprengmittelgesetz 2010). Das gilt neben der Bewilligung, die Sie für den Besitz brauchen (§ 22). -/
theorem frage_sprengm_verzeichnis_zehn : verzeichnisAufbewahrung ⟨2016, 3, 2⟩ ⟨2026, 3, 1⟩ .nein = some .aufbewahren := by
  decide

/-- **Frage:** Ihr Gewerbe in Österreich endet, und Sie haben Verzeichnisse über Sprengmittel, deren letzter Eintrag erst ein Jahr alt ist. Müssen Sie sie selbst zehn Jahre aufheben?
    **Antwort:** Nein, Sie müssen sie abschließen und unverzüglich der Behörde übergeben (§ 33 Abs 4 Sprengmittelgesetz 2010). Für die Daten des Kennzeichnungsverzeichnisses gilt eine eigene Aufbewahrung von zehn Jahren, auch wenn der Betrieb eingestellt wird (§ 12 Abs 3). Sprengmittel, die Sie noch haben, dürfen Sie nur mit Bewilligung besitzen (§ 22). -/
theorem frage_sprengm_gewerbeende : verzeichnisAufbewahrung ⟨2025, 3, 2⟩ ⟨2026, 3, 2⟩ .ja = some .uebergeben := by decide

/-- **Frage:** Der Beauftragte für Sprengmittel Ihrer Firma in Österreich scheidet am 2. März 2026 aus. Reicht es, wenn Sie bis 2. Juli 2026 einen neuen bestellen und der Behörde anzeigen?
    **Antwort:** Ja, dafür sind vier Monate vorgesehen. Das Ausscheiden selbst müssen Sie aber sofort melden (§ 27 Abs 1 Sprengmittelgesetz 2010). Sprengmittel darf Ihre Firma weiterhin nur mit Bewilligung besitzen (§ 22). -/
theorem frage_sprengm_nachbestellung : nachbestellungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 7, 2⟩ = some .ja := by decide +kernel

end AustrianLawLean.Fragen.SprengmittelFristen
