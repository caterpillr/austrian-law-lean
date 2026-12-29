import AustrianLawLean.KrntSpAG.Spielautomaten
import AustrianLawLean.KrntSpAG.Spielerschutz
import AustrianLawLean.SlbgWettUG.Wettunternehmer

/-!
# Fragen: Glücksspielautomaten in Kärnten und Wettunternehmen in Salzburg

Beispielfragen an die Module `KrntSpAG` (Kärntner Spiel- und Glücksspielautomatengesetz) und `SlbgWettUG` (Salzburger
Wettunternehmergesetz). Die Antworten gelten im Modell (Fassung am 29. Dezember 2026, Geltungsbeginn jeweils im Kopf des Moduls).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.GlueckspielLaender

open AustrianLawLean.KrntSpAG AustrianLawLean.SlbgWettUG AustrianLawLean.Grundlagen.Wertung

/-- **Frage:** Ich möchte in Kärnten einen Automatensalon mit zwölf Glücksspielautomaten eröffnen. Der Standort liegt 80 Meter
Luftlinie von einer Schule. Darf ich das?
    **Antwort:** Nein. Ein Automatensalon muss mindestens 100 Meter Luftlinie von Schulen, Verkehrsknoten, Sportplätzen,
    Schülerheimen, Horten und Geschäftsstellen des Arbeitsmarktservice entfernt sein; diesen Mindestabstand gibt es ohne
    Ausnahme (§ 10 Abs 5 K-SGAG). Zwölf Automaten sind zulässig, weil ein Salon zehn bis 50 Automaten haben muss (§ 10 Abs 2).
    Bei 100 Metern hängt die Antwort davon ab, ob der Standort den Kinder- und Spielerschutz tatsächlich nicht gefährdet; außerdem muss er
    300 Meter (Gemeinde bis 10 000 Einwohner) oder 150 Meter (größere Gemeinde) von einem bestehenden Automatensalon entfernt sein
    (§ 10 Abs 4 lit b und c). -/
theorem frage_kaernten_abstand :
    standortAbstandNichtEntgegen 80 .offen = .nein ∧
    standortAbstandNichtEntgegen 100 .offen = .offen ∧
    standortAbstandNichtEntgegen 100 .ja = .ja ∧
    salonAnzahlZulaessig 12 = .ja := by
  decide

/-- **Frage:** Ein Spieler sitzt in Kärnten seit zwei Stunden ohne Pause am Automaten. Darf der Automat noch ein Spiel annehmen?
    **Antwort:** Nein. Nach zwei Stunden ununterbrochener Spieldauer lässt der Automat kein weiteres Spiel zu; das laufende Spiel
    wird beendet und das Guthaben ausgezahlt (§ 15 Abs 1 lit g K-SGAG). Vor 120 Minuten greift diese Abkühlungspflicht noch nicht. -/
theorem frage_kaernten_abkuehlung :
    abkuehlungFaellig 119 = .nein ∧ abkuehlungFaellig 120 = .ja := by
  decide

/-- **Frage:** Ein Wettbüro in Salzburg möchte als Buchmacher arbeiten. Sein Kreditrahmen bei einer Bank in Österreich beträgt
250.000 Euro, gültig für zwölf Monate. Reicht das?
    **Antwort:** Nein. Ein Buchmacher braucht eine Kreditrahmenbestätigung über mindestens 300.000 Euro, gültig für mindestens ein
    Jahr (§ 8 Z 1 S.WuG). Mit 250.000 Euro fehlt der Betrag; mit 300.000 Euro wäre das Erfordernis erfüllt. -/
theorem frage_salzburg_kredit :
    kreditNachweisGenuegt .buchmacher 250000 12 .ja .ja = .nein ∧
    kreditNachweisGenuegt .buchmacher 300000 12 .ja .ja = .ja := by
  decide

/-- **Frage:** Darf eine Wettannahmestelle in Salzburg um halb sechs Uhr früh geöffnet sein?
    **Antwort:** Nein, wenn sie nicht in einem Gastgewerbebetrieb liegt: Sie ist von 00:00 bis 06:00 Uhr geschlossen zu halten,
    außer bei sportlichen Großereignissen in einer Zeitzone mit mehr als drei Stunden Abweichung (§ 19 Abs 1 und 2 S.WuG). In
    einem Gastgewerbebetrieb ist das offen, weil dort auch dessen Betriebszeiten gelten. -/
theorem frage_salzburg_oeffnungszeit :
    schliessungPflicht 330 .nein = .ja ∧ schliessungPflicht 330 .ja = .offen ∧ schliessungPflicht 360 .nein = .nein := by
  decide

end AustrianLawLean.Fragen.GlueckspielLaender
