import AustrianLawLean.KtnStrG.Kreuzungen
import AustrianLawLean.KtnStrG.Bewilligung

/-!
# Fragen: Winterdienst, Kreuzungen und Straßenbewilligung in Kärnten

Beispielfragen an die Module `KtnStrG.Erhaltungspflicht`, `KtnStrG.Kreuzungen` und `KtnStrG.Bewilligung`. Die Antworten gelten im
Modell (siehe Dateikopf der Module), Stand des Kärntner Straßengesetzes 2017 laut RIS am 29. 12. 2026. Keine Rechtsauskunft. Siehe
README.
-/

namespace AustrianLawLean.Fragen.KtnStrassenErhaltung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.KtnStrG.Erhaltungspflicht
open AustrianLawLean.KtnStrG.Kreuzungen
open AustrianLawLean.KtnStrG.Bewilligung

/-- **Frage:** Vor Ihrem Haus an einer Landesstraße in einem Ort in Kärnten liegt der von der Straße geräumte Schnee. Muss ihn die
Gemeinde auf ihre Kosten abführen, wenn weder Sie noch andere Anrainer dazu verpflichtet sind?
**Antwort:** Ja. In Kärnten besorgt die Gemeinde an Landesstraßen im Ortsgebiet die Abfuhr des abgeräumten Schnees auf eigene Kosten
(§ 28 Kärntner Straßengesetz 2017). -/
theorem frage_ktn_schnee_abfuhr :
    gemeindeLeistet ⟨2027, 1, 10⟩ .landesstrasse true .schneeAbfuhr .nein = some .ja := by decide

/-- **Frage:** Trägt in Kärnten die Straßenverwaltung die Kosten der Schneeräumung auf einer Verbindungsstraße?
**Antwort:** Nein. Bei Verbindungsstraßen tragen sie die zur Erhaltung dieser Straße Verpflichteten (§ 34 Abs 3). -/
theorem frage_ktn_verbindungsstrasse_schnee :
    winterKosten ⟨2027, 1, 10⟩ .verbindungsstrasse .schneeraeumung = some .erhaltungspflichtige := by decide

/-- **Frage:** Eine Gemeindestraße verläuft in Kärnten überwiegend an der Grenze zweier Gemeinden. Muss eine Gemeinde sie allein
erhalten?
**Antwort:** Nein. Beide Gemeinden sind zu gleichen Teilen zur Herstellung und Erhaltung verpflichtet (§ 22 Abs 2). -/
theorem frage_ktn_grenzstrasse : gemeindeAnteil ⟨2027, 1, 10⟩ true false = some (1 / 2) := by decide +kernel

/-- **Frage:** Eine Brücke führt eine Verbindungsstraße über eine Landesstraße in Kärnten. Sie wurde weder zu einer höheren Straßengruppe erklärt (§ 5 Abs 3) noch ist sie ein früheres Bundesstraßen-Bauwerk (§ 30 Abs 4). Erhält die Landesverwaltung die Brücke?
**Antwort:** Nein. Die Überbrückung erhält, wer die Straße erhält, in deren Zug sie liegt, hier die Erhaltungspflichtigen der
Verbindungsstraße (§ 30 Abs 2). -/
theorem frage_ktn_bruecke :
    erhalter ⟨2027, 1, 10⟩ false false (.ueberbrueckung (.oeffentlich .verbindungsstrasse)) (.oeffentlich .verbindungsstrasse)
      (.oeffentlich .landesstrasse) = some (.derStrasse (.oeffentlich .verbindungsstrasse)) := by decide

/-- **Frage:** Sie wollen in Kärnten mit einer privaten Zufahrtsstraße eine neue Kreuzung an einer Gemeindestraße herstellen. Brauchen
Sie eine Bewilligung der Straßenbehörde?
**Antwort:** Ja. Neue Kreuzungen nicht öffentlicher Straßen mit öffentlichen Straßen brauchen sie (§ 31 Abs 1). -/
theorem frage_ktn_neue_kreuzung :
    neueKreuzungBewilligung ⟨2027, 1, 10⟩ .nichtOeffentlich (.oeffentlich .gemeindestrasse) = some true := by decide

/-- **Frage:** Ihre Wohnung liegt an einer bestehenden Landesstraße in Kärnten, das Haus wurde vor 20 Jahren bewilligt. Haben Sie ein
Recht auf Lärmschutzmaßnahmen nach dem Straßengesetz?
**Antwort:** Nein. Maßnahmen dürfen vorgesehen werden, aber § 10 Abs 1 bis 4 begründen keine subjektiven Rechte (§ 10 Abs 4 und 6). -/
theorem frage_ktn_laermschutz :
    massnahmeBestehendeStrasse ⟨2027, 1, 10⟩ ⟨2007, 1, 10⟩ = some .ja ∧
    subjektivesRechtAus10 ⟨2027, 1, 10⟩ 4 = some false := by decide +kernel

/-- **Frage:** Die Landesstraße vor Ihrem Haus in Kärnten soll durch Maßnahmen aus einem Aktionsplan leiser werden. Kann man Sie zu
einem Kostenbeitrag verpflichten?
**Antwort:** Nein. Für Maßnahmen aus Aktionsplänen dürfen Nachbarn nicht zu Kostenbeiträgen verpflichtet werden (§ 10 Abs 5). -/
theorem frage_ktn_aktionsplan :
    kostenbeitragNachbar ⟨2027, 1, 10⟩ true true = some false := by decide

/-- **Frage:** Die Trasse einer neuen Straße läuft in Kärnten unmittelbar über Ihr Grundstück. Können Sie gegen die
Straßenbewilligung wegen Verletzung der technischen Lärmschutznormen Beschwerde erheben?
**Antwort:** Ja. Unmittelbar von der Trassenführung betroffene Grundeigentümer haben dieses Recht (§ 13 Abs 8 Z 2). -/
theorem frage_ktn_trassenbeschwerde :
    beschwerderechtAus8 ⟨2027, 1, 10⟩ (.grundeigentuemer true) .laermnorm = some true := by decide

/-- **Frage:** Ist in Kärnten ein Nachbar, dessen Grundstück die Trasse nicht berührt, Partei im Bewilligungsverfahren für eine
Straße?
**Antwort:** Nein. Parteien sind außer dem Antragsteller nur die örtlich in Betracht kommenden Gemeinden (§ 13 Abs 3). -/
theorem frage_ktn_nachbar_partei : partei ⟨2027, 1, 10⟩ .andere = some .keine := by decide

end AustrianLawLean.Fragen.KtnStrassenErhaltung
