import AustrianLawLean.FernsehExklG.Exklusivrechte
import AustrianLawLean.ZugKG.Zugangskontrolle

/-!
# Fragen: Fernsehübertragung, Kurzbericht und Zugangskontrolle

Beispielfragen an das Fernseh-Exklusivrechtegesetz und das Zugangskontrollgesetz, für die geltende Fassung am 29. 12. 2026.
Lesarten und Grenzen: siehe die Dateiköpfe der Module. Nicht für den Einzelfall. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.MedienZugang

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.FernsehExklG
open AustrianLawLean.ZugKG

/-- **Frage:** Ihr österreichischer Sender hat die Rechte an einem Ereignis, das in der Verordnung genannt ist. Frei empfangbar ist es für 65 von 100
Personen, die den ORF-Beitrag zahlen oder davon befreit sind. Ist damit die vorgeschriebene Reichweite erreicht?
**Antwort:** Nein, nötig sind mindestens 70 von 100. Ihre Pflicht kann trotzdem als erfüllt gelten, wenn Sie den freien Empfang
nachweislich und in zumutbarer Weise versucht haben (§ 3 Abs 1 und 5 Fernseh-Exklusivrechtegesetz). -/
theorem frage_fernseh_reichweite_65_von_100 :
    reichweiteAusreichend 65 100 = some false := by
  decide

/-- **Frage:** Ihr österreichischer Sender will für eine Nachrichtensendung einen Kurzbericht von 90 Sekunden übernehmen, ohne eine andere
Vereinbarung. Ist diese Länge zulässig?
**Antwort:** Das ist offen. Die Höchstdauer von 90 Sekunden ist eingehalten, zulässig ist aber nur die Dauer, die für die Nachricht
nötig ist (§ 5 Abs 3 Z 4 Fernseh-Exklusivrechtegesetz). -/
theorem frage_kurzbericht_90_sekunden :
    kurzberichtObergrenze 90 false = some true := by
  decide

/-- **Frage:** Ihr österreichischer Sender stellt die Nachrichtensendung mit dem Kurzbericht unverändert in seinem Abrufdienst bereit. Darf sie dort
sieben Tage bleiben?
**Antwort:** Ja, sieben Tage nach der Ausstrahlung sind erlaubt. Wann genau der letzte Tag endet, ist offen
(§ 5 Abs 5 Fernseh-Exklusivrechtegesetz). -/
theorem frage_bereitstellung_sieben_tage :
    bereitstellungFrist (7 * 24) = .ja ∧ bereitstellungFrist (7 * 24 + 1) = .offen := by
  decide

/-- **Frage:** Sie bestellen in Österreich aus dem Ausland eine Karte, mit der Sie Pay-TV ohne Entgelt sehen, und nutzen sie nur für sich. Machen
Sie sich nach dem Zugangskontrollgesetz strafbar?
**Antwort:** Nein. Das Einführen ist nur bei gewerbsmäßigem Handeln strafbar, und wer ausschließlich zum privaten Gebrauch einführt,
wird auch nicht als Beteiligter bestraft (§ 10 Abs 2 und 3 Zugangskontrollgesetz). -/
theorem frage_zugang_privater_erwerb_nein :
    strafbar { tat := .einfuehren, umgehung := .ja, gewerbsmaessig := .nein, verlangt := .ja, ausnahme := .nein } = .nein
      ∧ beteiligterAusgenommen .einfuehren true = true := by
  decide

/-- **Frage:** Ihr Geschäft in Österreich verkauft solche Karten gewerbsmäßig. Der Diensteanbieter hat bisher keine Verfolgung verlangt. Werden Sie
bestraft?
**Antwort:** Das ist offen. Verfolgt wird nur auf Verlangen des verletzten Diensteanbieters, und er kann es noch stellen
(§ 10 Abs 1 und 5 Zugangskontrollgesetz). -/
theorem frage_zugang_verkauf_ohne_verlangen_offen :
    strafbar { tat := .vertrieb, umgehung := .ja, gewerbsmaessig := .ja, verlangt := .nein, ausnahme := .nein } = .offen := by
  decide

end AustrianLawLean.Fragen.MedienZugang
