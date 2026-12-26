import AustrianLawLean.OoeLVBG.Arbeitszeit
import AustrianLawLean.OoeLVBG.Ausbildungskosten
import AustrianLawLean.OoeLVBG.Dienstverhinderung
import AustrianLawLean.OoeLVBG.Freistellungen
import AustrianLawLean.OoeLVBG.Urlaub

/-!
# Fragen: Vertragsbedienstete des Landes Oberösterreich (Krankenstand, Urlaub, Pflegefreistellung, Ausbildungskosten)

Beispielfragen an die Module unter `OoeLVBG`. Die Antworten gelten im Modell, mit den genannten Annahmen und für das am
26. Dezember 2026 geltende Recht. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.OoeLandesbedienstete

open AustrianLawLean.OoeLVBG.Dienstverhinderung in
/-- **Frage:** Ich bin Vertragsbedienstete des Landes Oberösterreich (keine Lehrperson) im sechsten Dienstjahr und bin seit 60 Tagen krank, ohne eigenes Verschulden und ohne
frühere Krankenstände. Bekomme ich noch den vollen Bezug?
**Antwort:** Ja, nach fünf Dienstjahren gebührt er bis zu 91 Kalendertage (§ 29 Abs 1). Nicht für Vertragslehrer II L. -/
theorem frage_voller_bezug :
    anspruch { musterKrank with dienstMonate := 72 } 60 = some .voll := by decide

open AustrianLawLean.OoeLVBG.Dienstverhinderung in
/-- **Frage:** Ich bin Vertragsbedienstete des Landes Oberösterreich (keine Lehrperson) im zweiten Dienstjahr und seit 100 Tagen krank. Bekomme ich noch etwas?
**Antwort:** Nein, bei Krankheit (kein Dienstunfall) unter fünf Dienstjahren sind es 42 Tage voll und 42 Tage zu 25%, ab dem 85. Tag nichts mehr aus § 29 (Krankengeld
der Krankenversicherung ist hier nicht geprüft). -/
theorem frage_lange_krank : anspruch musterKrank 100 = some .nichts := by decide

open AustrianLawLean.OoeLVBG.Urlaub in
/-- **Frage:** Ich bin Vertragsbedienstete des Landes Oberösterreich (keine Lehrperson) und habe noch 100 Stunden Urlaub aus 2026 und verbrauche sie nicht. Ist am 1. Jänner 2029 noch alles da?
**Antwort:** Nein, mit Ablauf des 31. Dezember 2028 verfällt die Hälfte, mit Ablauf des 31. Dezember 2029 der Rest (§ 42 Abs 1;
ohne Karenz; der Hinweis nach Abs 1a ist erfolgt). -/
theorem frage_verfall : verfall false true 2026 0 0 6000 ⟨2029, 1, 1⟩ = some 3000 := by decide +kernel

open AustrianLawLean.OoeLVBG.Urlaub in
/-- **Frage:** Ich bin Vertragsbedienstete des Landes Oberösterreich (keine Lehrperson) in Vollzeit, 30 Jahre alt und habe einen Grad der Behinderung von 50%, den ich bis 30. September
nachgewiesen habe. Habe ich 2026 mehr als 200 Stunden Urlaub?
**Antwort:** Ja, 240 Stunden (nach den ersten sechs Monaten des Dienstverhältnisses): 200 nach § 34 Abs 1 und 40 nach § 35 Abs 2 (vorausgesetzt, eine Grundlage des § 35 Abs 1 liegt
vor). -/
theorem frage_ooe_behinderung :
    jahresausmass { musterLage with grundlage := true, nachweisBisStichtag := true, grad := 50 } = some 14400 := by decide

open AustrianLawLean.OoeLVBG.Urlaub in
/-- **Frage:** Ich bin Vertragsbedienstete des Landes Oberösterreich (keine Lehrperson) und in meinem Urlaub vier Tage krank und melde das richtig. Zählen diese Tage auf den Urlaub?
**Antwort:** Nein, bei mehr als drei Kalendertagen keine Anrechnung (§ 41 Abs 1 und 2; mit ärztlicher Bestätigung beim
Wiederantritt; ohne Vorsatz, grobe Fahrlässigkeit oder
ursächliche Nebenerwerbstätigkeit). -/
theorem frage_ooe_krank_im_urlaub : keineAnrechnung 4 false .ja false = .ja := by decide

open AustrianLawLean.OoeLVBG.Urlaub in
/-- **Frage:** Ich bin Vertragsbedienstete des Landes Oberösterreich (keine Lehrperson) und trete unberechtigt vorzeitig aus. Verliere ich damit die Urlaubsersatzleistung ganz?
**Antwort:** Nein, seit 1. Oktober 2024 bleibt sie, aber auf der Grundlage von vier Wochendienstzeiten statt des vollen
Jahresurlaubs (§ 45 Abs 2a). Beispiel: Ende am 30. Juni 2026, 40 Stunden verbraucht. -/
theorem frage_austritt :
    ersatzAusmass false ⟨2026, 6, 30⟩ .unberechtigterAustritt 12000 2400 181 2400 = some (2360, 12000) := by decide

open AustrianLawLean.OoeLVBG.Freistellungen in
/-- **Frage:** Ich bin Vertragsbedienstete des Landes Oberösterreich (keine Lehrperson). Mein elfjähriges Kind ist krank, die erste Woche Pflegefreistellung habe ich verbraucht. Bekomme ich eine zweite?
**Antwort:** Ja, bis zu einer weiteren Woche, wenn das Kind bei mir wohnt oder mein eigenes ist (§ 50 Abs 4 und 9). -/
theorem frage_zweite_woche : anspruchRest musterKind 2400 2400 = some 2400 := by decide

open AustrianLawLean.OoeLVBG.Arbeitszeit in
/-- **Frage:** Ich bin Vertragsbedienstete des Landes Oberösterreich (keine Lehrperson). Darf mich das Land ohne Weiteres 14 Stunden an einem Tag arbeiten lassen?
**Antwort:** Nein, die Grenze ist 13 Stunden. Länger geht es bei den Tätigkeiten des § 23a Abs 2 mit verlängerter Ruhezeit, bei
außergewöhnlichen Ereignissen (§ 23a Abs 5) und, wo die Grenze nach § 23f nicht gilt (etwa Betriebe). -/
theorem frage_tagesdienst : tagZulaessig ⟨2026, 3, 2⟩ 840 false false = some false := by decide

open AustrianLawLean.OoeLVBG.Ausbildungskosten in
/-- **Frage:** Ich bin Vertragsbedienstete des Landes Oberösterreich (keine Lehrperson) und scheide nach meiner Kündigung nach 30 vollen Kalendermonaten nach dem Abschlussmonat einer vom Land bezahlten Ausbildung (6 000 Euro Kosten, über der
Schwelle). Muss ich alles zurückzahlen?
**Antwort:** Nein, die Hälfte, also 3 000 Euro (§ 59 Abs 3; kein Befreiungsgrund, kein Sondervertrag). -/
theorem frage_ausbildung :
    ersatz ⟨2023, 1, 1⟩ ⟨2026, 6, 30⟩ false .pflichtig .keine 600000 500000 1000000 30 = some 300000 := by decide

open AustrianLawLean.OoeLVBG.Urlaub in
/-- **Frage:** Ich bin Vertragsbedienstete des Landes Oberösterreich (keine Lehrperson), werde am 1. Oktober 2026 51 und bin seit zwölf Jahren beim Land. Habe ich 2026 schon 240 Stunden?
**Antwort:** Offen, wenn das Dienstalter unter 25 Jahren liegt. Das 51. Lebensjahr endet mit Ablauf des 30. September, des Stichtags; der Text sagt nicht, ob das genügt. -/
theorem frage_stichtag_offen :
    jahresausmass { musterLage with geburt := ⟨1975, 10, 1⟩, jahreImDienstverhaeltnis := 12 } = none := by decide

end AustrianLawLean.Fragen.OoeLandesbedienstete
