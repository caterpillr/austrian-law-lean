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
/-- **Frage:** Sie sind im Vertragsdienst des Landes Oberösterreich, aber keine Lehrperson. Sie sind im sechsten Dienstjahr und seit 60 Tagen ohne eigenes Verschulden krank. Frühere Krankenstände gibt es nicht. Bekommen Sie noch den vollen Bezug?
**Antwort:** Ja, beim Land Oberösterreich gebührt er nach fünf Dienstjahren bis zu 91 Kalendertage. Für Vertragslehrpersonen im Schema II L gilt das nicht. -/
theorem frage_voller_bezug :
    anspruch { musterKrank with dienstMonate := 66 } 60 = some .voll := by decide

open AustrianLawLean.OoeLVBG.Dienstverhinderung in
/-- **Frage:** Sie sind im Vertragsdienst des Landes Oberösterreich, aber keine Lehrperson. Sie sind im zweiten Dienstjahr und seit 100 Tagen krank, ohne Dienstunfall. Bekommen Sie noch Bezug vom Land?
**Antwort:** Nein, in Oberösterreich sind es vor fünf Dienstjahren 42 Tage voll und dann 42 Tage zu einem Viertel. Ab dem 85. Tag zahlt das Land nichts mehr. Die Leistungen Ihrer Krankenversicherung sind davon getrennt. -/
theorem frage_lange_krank : anspruch musterKrank 100 = some .nichts := by decide

open AustrianLawLean.OoeLVBG.Urlaub in
/-- **Frage:** Sie sind im Vertragsdienst des Landes Oberösterreich, aber keine Lehrperson. Von Ihrem Urlaub aus 2026 sind noch 100 Stunden offen. Sind sie am 1. Jänner 2029 noch alle da?
**Antwort:** Nein, in Oberösterreich ist dann die Hälfte verfallen. Die andere Hälfte verfällt mit Ende 2029. Das gilt ohne Karenz und wenn das Land Sie rechtzeitig auf den Verfall hingewiesen hat. Ohne diesen Hinweis verfällt nichts in dieser Weise. -/
theorem frage_verfall : verfall false true 2026 0 0 6000 ⟨2029, 1, 1⟩ = some 3000 := by decide +kernel

open AustrianLawLean.OoeLVBG.Urlaub in
/-- **Frage:** Sie sind im Vertragsdienst des Landes Oberösterreich, aber keine Lehrperson. Sie arbeiten Vollzeit, sind 30 Jahre alt und haben eine Behinderung von 50 Prozent. Sie haben sie bis 30. September nachgewiesen. Haben Sie 2026 mehr als 200 Stunden Urlaub?
**Antwort:** Ja, in Oberösterreich sind es nach den ersten sechs Monaten im Dienst 240 Stunden. Zu den 200 Stunden kommen 40 dazu. Voraussetzung ist eine anerkannte Grundlage für die Behinderung. -/
theorem frage_ooe_behinderung :
    jahresausmass { musterLage with grundlage := true, nachweisBisStichtag := true, grad := 50 } = some 14400 := by decide

open AustrianLawLean.OoeLVBG.Urlaub in
/-- **Frage:** Sie sind im Vertragsdienst des Landes Oberösterreich, aber keine Lehrperson. Sie sind im Urlaub vier Tage krank und melden das richtig. Zählen diese Tage auf den Urlaub?
**Antwort:** Nein, in Oberösterreich zählen mehr als drei Kalendertage Krankheit nicht als Urlaub. Sie müssen beim Wiederantritt eine ärztliche Bestätigung vorlegen. Das gilt nicht, wenn Sie die Krankheit vorsätzlich oder grob fahrlässig herbeigeführt haben oder sie von einer Nebentätigkeit kommt. -/
theorem frage_ooe_krank_im_urlaub : keineAnrechnung 4 false .ja false = .ja := by decide

open AustrianLawLean.OoeLVBG.Urlaub in
/-- **Frage:** Sie sind im Vertragsdienst des Landes Oberösterreich, aber keine Lehrperson. Sie treten unberechtigt vorzeitig aus. Verlieren Sie damit die Urlaubsersatzleistung ganz?
**Antwort:** Nein, in Oberösterreich entfällt sie nicht von vornherein. Gerechnet wird aber nur mit vier Wochen Urlaub im Jahr, anteilig und abzüglich Ihres Verbrauchs. Dann kann auch nichts übrig bleiben. -/
theorem frage_austritt :
    ersatzAusmass false ⟨2026, 6, 30⟩ .unberechtigterAustritt 12000 2400 181 2400 = some (2360, 12000) := by decide

open AustrianLawLean.OoeLVBG.Freistellungen in
/-- **Frage:** Sie sind im Vertragsdienst des Landes Oberösterreich, aber keine Lehrperson. Ihr elfjähriges Kind ist krank und die erste Woche Pflegefreistellung ist verbraucht. Bekommen Sie eine zweite?
**Antwort:** Ja, in Oberösterreich gibt es bis zu eine weitere Woche. Das gilt für ein eigenes Kind oder ein Kind, das bei Ihnen wohnt. -/
theorem frage_zweite_woche : anspruchRest musterKind 2400 2400 = some 2400 := by decide

open AustrianLawLean.OoeLVBG.Arbeitszeit in
/-- **Frage:** Sie sind im Vertragsdienst des Landes Oberösterreich, aber keine Lehrperson. Darf das Land Sie ohne Weiteres 14 Stunden an einem Tag arbeiten lassen?
**Antwort:** Nein, in Oberösterreich liegt die Grenze bei 13 Stunden am Tag. Länger geht es nur in bestimmten Tätigkeiten mit verlängerter Ruhezeit oder bei außergewöhnlichen Ereignissen. Für manche Bedienstete, etwa in Betrieben, gilt die Grenze nicht. -/
theorem frage_tagesdienst : tagZulaessig ⟨2026, 3, 2⟩ 840 false false false musterPerson = some .nein := by decide

open AustrianLawLean.OoeLVBG.Ausbildungskosten in
/-- **Frage:** Sie sind im Vertragsdienst des Landes Oberösterreich, aber keine Lehrperson. Nach einer vom Land bezahlten Ausbildung um 6.000 Euro kündigen Sie und scheiden 30 volle Monate nach dem Abschlussmonat aus. Die Kosten liegen über der Schwelle. Müssen Sie alles zurückzahlen?
**Antwort:** Nein, in Oberösterreich sind es dann 3.000 Euro, also die Hälfte. Voraussetzung ist, dass keine Ausnahme greift und kein Sondervertrag etwas anderes regelt. -/
theorem frage_ausbildung :
    ersatz ⟨2023, 1, 1⟩ ⟨2026, 6, 30⟩ false .pflichtig .keine 600000 500000 1000000 30 = some 300000 := by decide

open AustrianLawLean.OoeLVBG.Urlaub in
/-- **Frage:** Sie sind im Vertragsdienst des Landes Oberösterreich, aber keine Lehrperson. Sie werden am 1. Oktober 2026 51 und sind seit zwölf Jahren beim Land. Haben Sie 2026 schon 240 Stunden Urlaub?
**Antwort:** Offen, wenn Ihr Dienstalter in Oberösterreich unter 25 Jahren liegt. Das 51. Lebensjahr endet mit dem 30. September, dem Stichtag. Das Gesetz sagt nicht, ob das genügt. -/
theorem frage_stichtag_offen :
    jahresausmass { musterLage with geburt := ⟨1975, 10, 1⟩, jahreImDienstverhaeltnis := 12 } = none := by decide

end AustrianLawLean.Fragen.OoeLandesbedienstete
