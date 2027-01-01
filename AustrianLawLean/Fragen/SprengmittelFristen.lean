import AustrianLawLean.SprengmG.Fristen
import AustrianLawLean.SprengmG.Lager
import AustrianLawLean.SprengmG.Verantwortliche

/-!
# Fragen: Sprengmittel – Erben, Fund, Lager, Verzeichnisse und Verantwortliche

Beispielfragen an die Module `SprengmG.Fristen`, `SprengmG.Lager` und `SprengmG.Verantwortliche`. Die Antworten gelten für
Österreich; die Daten und Tatfragen sind als Annahme gesetzt.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.SprengmittelFristen

open AustrianLawLean.SprengmG.Fristen AustrianLawLean.SprengmG.Lager AustrianLawLean.SprengmG.Verantwortliche
open AustrianLawLean.Grundlagen.Wertung

/-- **Frage:** Seit 2. März 2026 gehören Ihnen in Österreich geerbte Sprengmittel, und Sie haben noch keinen Schein. Genügt es, wenn Sie
    bis 30. März 2026 den Sprengmittelschein beantragen?
    **Antwort:** Ja, damit ist die Frist von vier Wochen ab dem Eigentumserwerb gewahrt. Wird der Antrag abgewiesen, müssen Sie
    die Sprengmittel binnen vier Wochen ab Rechtskraft einem Berechtigten überlassen (§ 6 Sprengmittelgesetz 2010). -/
theorem frage_erbe_antrag :
    nachTod ⟨2026, 3, 2⟩ (some ⟨2026, 3, 30⟩) none ⟨2026, 5, 1⟩ .nein = some .gewahrt ∧
      nachRechtskraft ⟨2026, 6, 1⟩ none ⟨2026, 6, 30⟩ = some .sicherstellen := by decide +kernel

/-- **Frage:** Seit 2. März 2026 gehören Ihnen in Österreich geerbte Sprengmittel. Sie haben keinen Schein und weder einen Schein beantragt noch sie
    jemandem überlassen. Muss die Behörde am 31. März 2026 einschreiten?
    **Antwort:** Ja, die Frist von vier Wochen ist vorbei, und die Behörde muss die Sprengmittel sicherstellen
    (§ 6 Abs 3 Sprengmittelgesetz 2010). -/
theorem frage_erbe_versaeumt :
    nachTod ⟨2026, 3, 2⟩ none none ⟨2026, 3, 31⟩ .nein = some .sicherstellen := by decide +kernel

/-- **Frage:** Sie haben in Österreich Sprengmittel gefunden, die offenbar in niemandes Gewahrsam sind, und die Polizei hat sie am
    2. März 2026 sichergestellt. Gehören sie dem Bund, wenn sich bis 3. September 2026 kein Berechtigter gefunden hat, dem
    sie ausgefolgt werden konnten?
    **Antwort:** Ja, nach sechs Monaten ohne Ausfolgung geht das Eigentum auf den Bund über (§ 8 Abs 2
    Sprengmittelgesetz 2010). -/
theorem frage_fund_bund :
    eigentumBundNachFund ⟨2026, 3, 2⟩ none .nein ⟨2026, 9, 3⟩ = some .ja := by decide +kernel

/-- **Frage:** Die Polizei hat bei Ihnen in Österreich wegen Gefahr im Verzug Sprengmittel sichergestellt, die Behörde entzieht
    Ihnen die Bewilligung aber nicht. Bekommen Sie die Sprengmittel zurück?
    **Antwort:** Ja, die Behörde hat sie wieder auszufolgen (§ 40 Abs 3 Sprengmittelgesetz 2010). Anders ist es, wenn sie nach einer
    Verwaltungsübertretung für verfallen erklärt werden (§ 41). -/
theorem frage_zurueck : verbleib .nichtEntzogen none ⟨2026, 3, 1⟩ = some .zurueck := by decide

/-- **Frage:** Ihre Bewilligung für Sprengmittel wurde in Österreich entzogen, und der Bescheid ist seit 2. März 2026
    rechtskräftig. Dürfen Sie die Sprengmittel bis zum 30. März 2026 einfach behalten und danach noch an eine berechtigte
    Person weitergeben?
    **Antwort:** Nein, übergeben müssen Sie sie binnen vier Wochen ab Rechtskraft; geschieht das erst am 31. März, werden sie
    sichergestellt (§ 42 Abs 2 Sprengmittelgesetz 2010). -/
theorem frage_entzogen :
    nachRechtskraft ⟨2026, 3, 2⟩ (some (⟨2026, 3, 31⟩, .ja)) ⟨2026, 5, 1⟩ = some .sicherstellen := by
  decide +kernel

/-- **Frage:** Darf man in Österreich 11 Kilogramm Sprengstoff außerhalb eines bewilligten Lagers aufbewahren?
    **Antwort:** Nein, außerhalb bewilligter Lager sind höchstens zehn Kilogramm erlaubt. Ausgenommen vom Sprengmittelgesetz sind etwa die
    Gebietskörperschaften, Lager nach dem Mineralrohstoffgesetz oder dem Munitionslagergesetz und bestimmte Erzeugungs- oder
    Verarbeitungslager nach der Gewerbeordnung (§§ 2, 34 Sprengmittelgesetz 2010). -/
theorem frage_elf_kilo : lagerung .nein 11000 = .verboten := by decide

/-- **Frage:** Darf ein Sprengmittellager in Österreich für genau 10 Tonnen bewilligt werden?
    **Antwort:** Nein, die Höchstmenge in einem Lager darf zehn Tonnen nicht erreichen (§ 35 Abs 4 Sprengmittelgesetz 2010). -/
theorem frage_zehn_tonnen : hoechstbelagErlaubt 10000000 = false := by decide

/-- **Frage:** Wie oft prüft die Behörde in Österreich ein Sprengmittellager für höchstens 500 Kilogramm: genügt eine
    Überprüfung alle drei Jahre?
    **Antwort:** Ja, spätestens drei Jahre nach der letzten Überprüfung; bei größeren Lagern schon nach einem Jahr. Liegen
    Anhaltspunkte für Verstöße vor, prüft sie auch früher (§ 35 Abs 5 Sprengmittelgesetz 2010). -/
theorem frage_pruefung_klein : pruefAbstandJahre 500000 = 3 ∧ pruefAbstandJahre 500001 = 1 ∧
      ueberpruefungGeboten ⟨2026, 3, 2⟩ 500000 ⟨2026, 4, 1⟩ .ja = some .ja := by decide +kernel

/-- **Frage:** Sie führen in Österreich Verzeichnisse über Sprengmittel und Ihr letzter Eintrag ist vom 2. März 2016. Müssen Sie
    sie am 1. März 2026 noch aufbewahren, wenn Ihr Gewerbe nicht beendet ist?
    **Antwort:** Ja, mindestens zehn Jahre ab dem letzten Eintrag (§ 33 Abs 4 Sprengmittelgesetz 2010). -/
theorem frage_verzeichnis_zehn : verzeichnisAufbewahrung ⟨2016, 3, 2⟩ ⟨2026, 3, 1⟩ .nein = some .aufbewahren := by
  decide

/-- **Frage:** Ihr Gewerbe in Österreich endet, und Sie haben Verzeichnisse über Sprengmittel, deren letzter Eintrag erst ein
    Jahr alt ist. Müssen Sie sie selbst zehn Jahre aufheben?
    **Antwort:** Nein, Sie müssen sie abschließen und unverzüglich der Behörde übergeben (§ 33 Abs 4
    Sprengmittelgesetz 2010). Für die Daten des Kennzeichnungsverzeichnisses gilt eine eigene Aufbewahrung von zehn Jahren,
    auch wenn der Betrieb eingestellt wird (§ 12 Abs 3). -/
theorem frage_gewerbeende : verzeichnisAufbewahrung ⟨2025, 3, 2⟩ ⟨2026, 3, 2⟩ .ja = some .uebergeben := by decide

/-- **Frage:** Der Beauftragte für Sprengmittel Ihrer Firma in Österreich scheidet am 2. März 2026 aus. Reicht es, wenn Sie
    bis 2. Juli 2026 einen neuen bestellen und der Behörde anzeigen?
    **Antwort:** Ja, dafür sind vier Monate vorgesehen. Das Ausscheiden selbst müssen Sie aber sofort melden (§ 27 Abs 1
    Sprengmittelgesetz 2010). -/
theorem frage_nachbestellung : nachbestellungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 7, 2⟩ = some .ja := by decide +kernel

/-- **Frage:** Kann eine Person in Österreich ein Mischladegerät für Sprengstoff allein bedienen, wenn es keine automatische
    Abschaltung des Ladevorgangs hat?
    **Antwort:** Nein, dann müssen zwei geeignete Personen zusammenwirken (§ 37 Abs 2 Sprengmittelgesetz 2010). -/
theorem frage_allein : bedienungZulaessig 1 .nein = .nein := by decide

/-- **Frage:** Ist eine Person in Österreich mit 20 Jahren als Beauftragter für Sprengmittel bestellbar?
    **Antwort:** Nein, sie muss das 21. Lebensjahr vollendet haben, zudem verlässlich und fachkundig sein
    (§ 26 Abs 3 Sprengmittelgesetz 2010). -/
theorem frage_beauftragter_alter :
    beauftragterBestellbar .ja .verlaesslich .ja .ja ⟨2005, 3, 3⟩ ⟨2026, 3, 2⟩ .ja .ja = .nein := by decide +kernel

end AustrianLawLean.Fragen.SprengmittelFristen
