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
    Bei 100 Metern hängt die Antwort davon ab, ob der Standort den Kinder- und Spielerschutz tatsächlich nicht gefährdet. -/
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
    **Antwort:** Nein. Wettannahmestellen sind zwischen 00:00 und 06:00 Uhr geschlossen zu halten (§ 19 Abs 1 S.WuG). Das gilt
    auch, wenn sie in einem Gastgewerbebetrieb liegen; dessen Betriebszeiten kommen hinzu. Um 06:00 Uhr selbst gilt die Pflicht
    nicht mehr; außerhalb der Nacht hängt sie von den Gastgewerbe-Zeiten ab, die das Modell nicht kennt (dann offen). -/
theorem frage_salzburg_oeffnungszeit :
    schliessungPflicht 330 .nein = .ja ∧ schliessungPflicht 330 .offen = .ja ∧ schliessungPflicht 360 .nein = .nein ∧
    schliessungPflicht 360 .offen = .offen := by
  decide

end AustrianLawLean.Fragen.GlueckspielLaender
