import AustrianLawLean.NOeLVBG.Dienstverhinderung
import AustrianLawLean.NOeLVBG.Urlaub
import AustrianLawLean.NOeLVBG.Arbeitszeit
import AustrianLawLean.NOeLVBG.Laufbahn
import AustrianLawLean.NOeLVBG.Ausbildungskosten

/-!
# Fragen: Vertragsbedienstete des Landes Niederösterreich (Krankenstand, Urlaub, Arbeitszeit, Jubiläum, Ausbildungskosten)

Keine Rechtsauskunft. Siehe README.

Die Antworten gelten nur für ältere Dienstverhältnisse, auf die noch das NÖ Landes-Vertragsbedienstetengesetz anwendbar ist
(für neuere gilt das NÖ Landes-Bedienstetengesetz, siehe Abschnitt „Für wen“ in den Modulen), und nach den Fassungen, die in den Modulen genannt sind. Ein Sondervertrag nach § 3 kann
Abweichendes vorsehen und ist nicht berücksichtigt.
-/

namespace AustrianLawLean.Fragen.NOeLandesbedienstete

open AustrianLawLean.NOeLVBG

/-- **Frage:** Sie haben ein älteres Dienstverhältnis beim Land Niederösterreich nach dem Landes-Vertragsbedienstetengesetz und
sind 20 Jahre dabei. Bekommen Sie bei einer Krankheit 182 Kalendertage lang Ihr volles Entgelt? **Antwort:** Ja, wenn für
Sie in Niederösterreich noch das Landes-Vertragsbedienstetengesetz gilt. Danach sind es 40 Prozent für weitere 182 Tage. Frühere
Krankenstände können diese Zeit verkürzen. Welches Gesetz für Sie gilt, sehen Sie im Dienstvertrag. -/
theorem frage_noelvbg_krankenstand :
    Dienstverhinderung.hoeheAmTag 240 0 6 182 = .voll ∧ Dienstverhinderung.hoeheAmTag 240 0 6 183 = .vierzig := by decide

/-- **Frage:** Sie werden im Dezember 2027 43 Jahre alt und haben ein älteres Dienstverhältnis beim Land Niederösterreich nach dem
Landes-Vertragsbedienstetengesetz. Haben Sie 2027 schon 240 Urlaubsstunden? **Antwort:** Offen. Sind Sie in Niederösterreich vor dem
1. Juli 2011 eingetreten und haben bis Ende 2012 keinen Antrag gestellt, gilt noch die alte Urlaubsregel. Sonst sind es 2027 schon
240 Stunden bei Vollbeschäftigung. Im Eintrittsjahr wird anteilig gerechnet. Welches Gesetz gilt, sehen Sie im Dienstvertrag. -/
theorem frage_noelvbg_urlaub_43 :
    Urlaub.jahresstunden Urlaub.beispielPerson 2027 = some 240 ∧
    Urlaub.jahresstunden { Urlaub.beispielPerson with altregelung := true } 2027 = none := by decide

/-- **Frage:** Darf Ihr Dienst beim Land Niederösterreich 14 Stunden dauern, wenn Sie ein älteres Dienstverhältnis nach dem
Landes-Vertragsbedienstetengesetz haben und nichts Außergewöhnliches passiert? **Antwort:** Nein. In Niederösterreich sind für
dieses Dienstverhältnis höchstens 13 Stunden erlaubt, wenn der Dienst weder an einem Stück bleiben muss noch auswärts stattfindet.
Für Betriebe und Einsätze des Katastrophenschutzes kann anderes gelten. Welches Gesetz für Sie gilt, sehen Sie im Dienstvertrag. -/
theorem frage_vierzehn_stunden :
    Arbeitszeit.tagesgrenze ⟨2026, 3, 2⟩ Arbeitszeit.beispielRahmen ⟨false, .nein⟩ 840 720 = some .verletzt := by decide

/-- **Frage:** Sie haben ein älteres Dienstverhältnis beim Land Niederösterreich nach dem Landes-Vertragsbedienstetengesetz und
dürfen die Dienstkleidung nur im Krankenhaus wechseln. Ist das Umziehen Dienstzeit? **Antwort:** Offen. Es ist Dienstzeit, wenn Sie
dabei fremdbestimmt sind. Das entscheidet das Gericht in Niederösterreich im Einzelfall. Für Betriebe kann anderes gelten. Welches
Gesetz für Sie gilt, sehen Sie im Dienstvertrag. -/
theorem frage_umkleiden :
    Arbeitszeit.umkleidezeitDienstzeit false true .offen = .offen ∧
    Arbeitszeit.umkleidezeitDienstzeit false true .ja = .ja := by decide

/-- **Frage:** Bekommen Sie nach 25 Dienstjahren in Niederösterreich drei Monatsbezüge als Jubiläumsbelohnung, wenn Sie ein älteres
Dienstverhältnis nach dem Landes-Vertragsbedienstetengesetz haben? **Antwort:** Ja, in Niederösterreich sind es 300 Prozent, wenn Sie
die letzten fünf Jahre durchgehend vollbeschäftigt waren. Bei einem Austritt ohne Grund oder einer verschuldeten Entlassung entfällt
sie. Ausbezahlt wird erst nach fünf Dienstjahren beim Land. Welches Gesetz für Sie gilt, sehen Sie im Dienstvertrag. -/
theorem frage_jubilaeum :
    Laufbahn.jubilaeum ⟨2026, 11, 1⟩ Laufbahn.beispielStand = some (.betrag 900000) := by decide

/-- **Frage:** Sie haben ein älteres Dienstverhältnis beim Land Niederösterreich nach dem Landes-Vertragsbedienstetengesetz und
kündigen gleich nach einer Ausbildung um genau 2 500 Euro. Müssen Sie die Kosten ersetzen? **Antwort:** Nein. In Niederösterreich
sind erst Kosten über 2 500 Euro zu ersetzen. Welches Gesetz für Sie gilt, sehen Sie im Dienstvertrag. -/
theorem frage_freigrenze :
    Ausbildungskosten.ersatz ⟨2026, 1, 20⟩ ⟨2026, 2, 15⟩ 250000 Ausbildungskosten.beispielLage = some .keiner := by decide

/-- **Frage:** Ihre Ausbildung um 6 000 Euro endete im Jänner 2025 und Ihr älteres Dienstverhältnis beim Land Niederösterreich nach dem
Landes-Vertragsbedienstetengesetz endet durch Kündigung am 31. Jänner 2026. Müssen Sie alles ersetzen? **Antwort:** Nein. In
Niederösterreich bleiben nach zwölf vollen Monaten 4 800 Euro, wenn keine Ausnahme greift. Endet das Dienstverhältnis schon am
20. Jänner 2026, sind es 4 900 Euro. Welches Gesetz für Sie gilt, sehen Sie im Dienstvertrag. -/
theorem frage_ausbildung_ein_jahr :
    Ausbildungskosten.ersatz ⟨2025, 1, 20⟩ ⟨2026, 1, 31⟩ 600000 Ausbildungskosten.beispielLage =
      some (.ersatz (480000 * 60)) ∧
    Ausbildungskosten.ersatz ⟨2025, 1, 20⟩ ⟨2026, 1, 20⟩ 600000 Ausbildungskosten.beispielLage =
      some (.ersatz (490000 * 60)) := by decide

end AustrianLawLean.Fragen.NOeLandesbedienstete
