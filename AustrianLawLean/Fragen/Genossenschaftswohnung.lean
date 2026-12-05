import AustrianLawLean.WGG.Entgelt
import AustrianLawLean.WGG.Finanzierungsbeitrag
import AustrianLawLean.WGG.Eigentum
import AustrianLawLean.WGG.Mietrecht

/-!
# Fragen: Genossenschaftswohnung

Beispielfragen an die Module von AP 67 (Wohnungsgemeinnützigkeitsgesetz). Die Antworten gelten im Modell
(siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Genossenschaftswohnung

/-! ## Finanzierungsbeitrag und Rückzahlung -/

open WGG.Finanzierungsbeitrag in
/-- **Frage:** Ich habe 2009 für meine Genossenschaftswohnung 14 000 Euro Finanzierungsbeitrag gezahlt.
    Die Benützungsbewilligung wurde 2009 erteilt, ich ziehe 2026 aus (17 Jahre später). Wie viel bekomme
    ich zurück? **Antwort:** 11 620 Euro: Der Beitrag wird mit 1 vH pro Jahr ab Benützungsbewilligung
    abgeschrieben, also 2380 Euro (§ 17 Abs 1 und 4 WGG). Ausgezahlt wird binnen acht Wochen nach der
    Räumung (§ 17 Abs 3 WGG). -/
theorem frage_rueckzahlung_17_jahre :
    anspruch 2009 1400000 17 = .betrag 1162000 := by
  decide

open WGG.Finanzierungsbeitrag in
/-- **Frage:** Mein Haus wurde 1954 bezogen und die Benützungsbewilligung ist von 1954. Bekomme ich meinen
    Baukostenbeitrag nach § 17 WGG zurück? **Antwort:** Nein, für Baulichkeiten mit Benützungsbewilligung
    vor dem 1. Jänner 1955 gelten § 17 Abs 1 und 2 WGG nicht (§ 17 Abs 5 WGG). -/
theorem frage_vor_1955 :
    anspruch 1954 1400000 70 = .geltenNicht := by
  decide

open WGG.Finanzierungsbeitrag in
/-- **Frage:** Ich ziehe aus und mein Nachmieter soll mir 12 000 Euro für den alten Finanzierungsbeitrag
    zahlen, obwohl ich nach der Abschreibung nur 11 620 Euro zurückbekäme. Darf die Genossenschaft das vom
    Nachmieter verlangen? **Antwort:** Nein, vom Nachfolgemieter darf neben dem Entgelt höchstens „der
    Betrag gemäß Abs. 1“ verlangt werden, das sind die 11 620 Euro (§ 17 Abs 2 WGG). -/
theorem frage_nachmieter :
    nachfolgerForderungOk 1200000 1400000 17 = false ∧ nachfolgerForderungOk 1162000 1400000 17 = true := by
  decide

/-! ## Entgelt -/

open WGG.Entgelt in
/-- **Frage:** Meine Genossenschaftswohnung hat 70 m² und wurde vor 17 Jahren erstmals bezogen. Die
    Genossenschaft schreibt mir 90 Euro im Monat Erhaltungs- und Verbesserungsbeitrag vor. Ist das zu viel,
    wenn man die Beträge des Gesetzestextes (0,50 und 2 Euro je m², ohne Wertsicherung) nimmt?
    **Antwort:** Mit diesen Nominalbeträgen ja: Nach 17 vollendeten Jahren ergibt sich ein Höchstsatz von
    1,22 Euro je m² und Monat (Lesart des „sechsten Jahres“, nach der anderen Lesart 1,28 Euro), bei 70 m²
    also 85,40 Euro (§ 14d Abs 2 WGG). Das Gesetz wertsichert die Beträge aber seit 1. April 2018 mit dem
    Verbraucherpreisindex; mit den heute geltenden Beträgen liegt die Grenze höher, und die Antwort für
    heute ist offen. -/
theorem frage_evb_70m2 :
    evbZulaessig {} 17 70 9000 = false ∧ evbZulaessig {} 17 70 8540 = true := by
  decide

open WGG.Entgelt in
/-- **Frage:** Die Genossenschaft verlangt weniger Miete, als ihre Kosten erfordern, damit die Wohnung
    billiger bleibt. Ist das zulässig? **Antwort:** Nein, das Entgelt darf nach § 13 Abs 1 WGG „nicht
    höher, aber auch nicht niedriger“ sein als zur Deckung der Aufwendungen, der Verwaltungskosten und der
    Rücklagen erforderlich ist. -/
theorem frage_zu_niedrig :
    pruefeKostendeckung 59000 60000 = .zuNiedrig ∧ pruefeKostendeckung 60000 60000 = .angemessen := by
  decide

/-! ## Kauf der Genossenschaftswohnung -/

open WGG.Eigentum in
/-- **Frage:** Ich wohne seit acht Jahren in meiner Genossenschaftswohnung und möchte sie kaufen. Kann ich
    jetzt einen Antrag auf Übertragung ins Wohnungseigentum stellen, und könnte ich ihn im selben Fenster
    noch einmal stellen, wenn der erste abgelehnt wird? **Antwort:** Ja, im achten Vertragsjahr liegt ein
    Antrag im Fenster vom sechsten bis zehnten Jahr; je Fenster ist aber nur ein Antrag möglich, ein
    zweiter erst ab dem elften Jahr (§ 15e Abs 1 WGG). Voraussetzung ist ein Anspruch nach § 15c lit a. -/
theorem frage_antrag_im_achten_jahr :
    antragZulaessig 8 0 = true ∧ antragZulaessig 9 1 = false ∧ antragZulaessig 11 0 = true := by
  decide

open WGG.Eigentum in
/-- **Frage:** Meine geförderte Wohnung hat 70 m², ich habe bei Einzug 200 Euro je m² Einmalbetrag gezahlt
    (Zusicherung der Förderung nach 2000), die Förderung war aufrecht. Das Haus wurde vor 35 Jahren
    erstmals bezogen. Habe ich noch den Anspruch nach § 15c lit a WGG? **Antwort:** Nein, der Anspruch nach
    lit a besteht längstens bis zum Ablauf des 30. Jahres nach Erstbezug. Es bleibt der Anspruch auf ein
    verbindliches Angebot der Genossenschaft nach lit b nur, wenn sie ein solches legt; ohne Angebot gibt es
    keinen Anspruch nach § 15c. -/
theorem frage_nach_30_jahren :
    anspruch { beispielUebertragung with monateSeitErstbezug := 420 } beispielObjekt false
      = .keinAnspruchNach15c ∧
    anspruch { beispielUebertragung with monateSeitErstbezug := 420 } beispielObjekt true = .litB := by
  decide

/-! ## Befristung -/

open WGG.Mietrecht in
/-- **Frage:** Die Genossenschaft will mir eine Wohnung nur auf zwei Jahre befristet vermieten (keine
    besondere Nutzung wie Heim oder Sanierung). Ist das zulässig? **Antwort:** Nein, nach § 20 Abs 1 Z 1 lit
    c WGG darf die Mindestbefristungsdauer von drei Jahren nur in den dort genannten Ausnahmefällen
    unterschritten werden. Für Befristungen von drei bis unter fünf Jahren ist die Rechtslage offen: das
    WGG nennt drei Jahre, das MRG für Unternehmer als Vermieter seit 2026 fünf Jahre (das Modell
    entscheidet das nicht). -/
theorem frage_befristung_zwei_jahre :
    befristungZulaessig 24 none = some false ∧ befristungZulaessig 36 none = none := by
  decide

end AustrianLawLean.Fragen.Genossenschaftswohnung
