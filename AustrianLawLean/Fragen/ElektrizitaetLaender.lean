import AustrianLawLean.SbgLEG.Strafen
import AustrianLawLean.VbgEWG.Strafen

/-!
# Fragen: Strafen im Elektrizitätsrecht von Salzburg und Vorarlberg

Beispielfragen an die Module `SbgLEG.Strafen` (Salzburger Landeselektrizitätsgesetz 1999, § 73) und `VbgEWG.Strafen`
(Vorarlberger Elektrizitätswirtschaftsgesetz, § 62). Fassungen: Salzburg ab 1. Jänner 2022, Vorarlberg ab 1. März 2024.
Die Antworten gelten für Taten ab diesen Tagen und im Modell; was das Modell offen lässt, bleibt offen.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.ElektrizitaetLaender

open AustrianLawLean.Elektrizitaet AustrianLawLean.SbgLEG AustrianLawLean.VbgEWG

/-- Kann in Salzburg einem Netzbetreiber mit 20 000 Kunden, der einem anderen Netzbetreiber den Netzzugang verweigert,
eine Strafe über 30 000 Euro drohen?
Nein: Ohne Großnetz beträgt die Höchststrafe 30 000 Euro (§ 73 Abs 2 und Abs 3 Z 6). -/
theorem frage_sbg_netzzugang_klein : rahmen .z6 20000 = ⟨0, euro 30000⟩ := by decide

/-- Muss in Salzburg ein Netzbetreiber mit mehr als 100 000 Kunden, der den Netzzugang verweigert, mindestens 50 000 Euro zahlen?
Ja: Bei Großnetzen liegt der Rahmen bei 50 000 bis 100 000 Euro (§ 73 Abs 3 Satz 3, Z 6). -/
theorem frage_sbg_netzzugang_gross : rahmen .z6 100000 = ⟨euro 50000, euro 100000⟩ := by decide

/-- Droht in Salzburg einem Erzeuger, der gegen die Pflichten nach § 30 Abs 3 verstößt, eine Mindeststrafe von 10 000 Euro,
auch wenn er nur wenige Kunden hat?
Ja: Die Mindeststrafe gilt für diese Pflicht unabhängig von der Kundenzahl (§ 73 Abs 3 Satz 2). -/
theorem frage_sbg_erzeuger_mindest : rahmen .z6a30 3 = ⟨euro 10000, euro 30000⟩ := by decide

/-- Kann in Vorarlberg eine Strafe von 80 000 Euro für die Verweigerung des Netzzugangs verhängt werden, wenn das Netz
150 000 Kunden hat?
Ja: Bei mindestens 100 000 Kunden liegt der Rahmen bei 50 000 bis 100 000 Euro (§ 62 Abs 1 lit c, Abs 4). -/
theorem frage_vbg_netzzugang_gross : rahmen .c 150000 = ⟨euro 50000, euro 100000⟩ := by decide

/-- Kann in Vorarlberg für einen Netzbetreiber mit 20 000 Kunden, der den Netzzugang verweigert, mehr als 50 000 Euro verhängt
werden?
Nein: Der Rahmen liegt bei 10 000 bis 50 000 Euro (§ 62 Abs 1 lit c, Abs 4; siehe Lesart im Modul). -/
theorem frage_vbg_netzzugang_klein : rahmen .c 20000 = ⟨euro 10000, euro 50000⟩ := by decide

/-- Gibt es in Vorarlberg für das Ändern einer Erzeugungsanlage ohne Bewilligung eine Mindeststrafe?
Nein: Die Strafe ist bis zu 10 000 Euro, ohne Untergrenze (§ 62 Abs 1 lit b, Abs 2). -/
theorem frage_vbg_aenderung_ohne_bewilligung : rahmen .b 150000 = ⟨0, euro 10000⟩ := by decide

end AustrianLawLean.Fragen.ElektrizitaetLaender
