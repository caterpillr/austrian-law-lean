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
    Die Benützungsbewilligung wurde 2009 erteilt und das Haus 2009 bezogen, ich ziehe 2026 aus (17 Jahre später). Wie viel bekomme
    ich zurück? **Antwort:** 11 620 Euro: Der Beitrag wird mit 1 vH pro Jahr ab Benützungsbewilligung
    abgeschrieben, also 2380 Euro (§ 17 Abs 1 und 4 WGG). Ausgezahlt wird binnen acht Wochen nach der
    Räumung (§ 17 Abs 3 WGG). Wäre das Haus vor dem 1. Juli 2000 bezogen worden, würde anders gerechnet. -/
theorem frage_rueckzahlung_17_jahre :
    anspruch 2009 (some ⟨2009, 1, 1⟩) 1400000 17 = .betrag 1162000 := by
  decide +kernel

open WGG.Finanzierungsbeitrag in
/-- **Frage:** Mein Haus wurde 1954 bezogen und die Benützungsbewilligung ist von 1954. Bekomme ich meinen
    Baukostenbeitrag zurück? **Antwort:** Offen: § 17 Abs 1 und 2 WGG gelten für Baulichkeiten mit Benützungsbewilligung
    vor dem 1. Jänner 1955 nicht (§ 17 Abs 5 WGG). Für Häuser, die vor dem 1. Juli 2000 bezogen wurden, ordnet § 39 Abs 27 WGG eine
    eigene Rückzahlung „abweichend von § 17 Abs. 1“ an und sagt nicht, ob sie auch die nach Abs 5 ausgenommenen Häuser erfasst. -/
theorem frage_vor_1955 :
    anspruch 1954 (some ⟨1954, 6, 1⟩) 1400000 70 = .offen := by
  decide +kernel

open WGG.Finanzierungsbeitrag in
/-- **Frage:** Haus 2009 bewilligt und bezogen. Ich ziehe aus und mein Nachmieter soll mir 12 000 Euro für den alten Finanzierungsbeitrag
    zahlen, obwohl ich nach der Abschreibung nur 11 620 Euro zurückbekäme. Darf die Genossenschaft das vom
    Nachmieter verlangen? **Antwort:** Nein, vom Nachfolgemieter darf neben dem Entgelt höchstens „der
    Betrag gemäß Abs. 1“ verlangt werden, das sind die 11 620 Euro (§ 17 Abs 2 WGG). Für Häuser, die vor dem 1. Juli 2000
    bezogen wurden, gilt das so nicht. -/
theorem frage_nachmieter :
    nachfolgerForderungOk 2009 (some ⟨2009, 1, 1⟩) 1200000 1400000 17 = .nein ∧
    nachfolgerForderungOk 2009 (some ⟨2009, 1, 1⟩) 1162000 1400000 17 = .ja := by
  decide +kernel

/-! ## Entgelt -/

open WGG.Entgelt in
/-- **Frage:** Meine Genossenschaftswohnung hat 70 m² und wurde vor 17 Jahren (17 vollendete Jahre)
    erstmals bezogen. Die Genossenschaft schreibt mir 110 Euro im Monat Erhaltungs- und
    Verbesserungsbeitrag vor. Ist das zu viel, wenn man die Beträge nimmt, die der Revisionsverband für
    1. April 2026 bis 31. März 2027 veröffentlicht hat? **Antwort:** Ja: Im 18. Jahr nach Erstbezug sind
    nach dieser Veröffentlichung (keine Rechtsnorm) höchstens 1,55 Euro je m² und Monat zulässig, bei 70 m²
    also 108,50 Euro (§ 14d Abs 2 WGG); 108,50 Euro wären noch in Ordnung. -/
theorem frage_evb_70m2 :
    decide (11000 ≤ evbSatzVerband2026 17 * 70) = false ∧ decide (10850 ≤ evbSatzVerband2026 17 * 70) = true := by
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
/-- **Frage:** Mein Nutzungsvertrag stammt aus September 2019, ich bin jetzt im achten Vertragsjahr und möchte die Wohnung kaufen. Kann
    ich einen Antrag auf Übertragung ins Wohnungseigentum stellen, und im selben Fenster noch einen, wenn der erste abgelehnt wird?
    **Antwort:** Ja: Bei Verträgen ab dem 1. August 2019 liegt das achte Jahr im Fenster vom sechsten bis zehnten Jahr; je Fenster ist nur
    ein Antrag möglich, der nächste erst ab dem elften Jahr (§ 15e Abs 1 WGG). Voraussetzung ist ein Anspruch nach § 15c lit a. -/
theorem frage_antrag_im_achten_jahr :
    antragZulaessig ⟨2019, 9, 1⟩ .spaetereUeberlassungGrundkosten true 8 beispielErstbezug (nachErstbezug 90) 0 = .ja ∧
    antragZulaessig ⟨2019, 9, 1⟩ .spaetereUeberlassungGrundkosten true 9 beispielErstbezug (nachErstbezug 100) 1 = .nein ∧
    antragZulaessig ⟨2019, 9, 1⟩ .spaetereUeberlassungGrundkosten true 11 beispielErstbezug (nachErstbezug 130) 0 = .ja := by
  decide +kernel

open WGG.Eigentum in
/-- **Frage:** Mein Vertrag stammt aus Jänner 2019 (spätere Überlassung mit Beitrag zu den Grundkosten), ich bin im achten Jahr. Kann ich
    jetzt schon einen Antrag stellen? **Antwort:** Nein. Für Verträge vor dem 1. August 2019 gilt das alte Fenster: im 11. bis 15.
    Vertragsjahr (§ 15e Abs 1 idF vor 2019, § 39 Abs 37 Satz 1 WGG), und wenn die Förderung dann noch läuft, auch im 16. bis 20. Jahr. -/
theorem frage_antrag_altvertrag :
    antragZulaessig ⟨2019, 1, 1⟩ .spaetereUeberlassungGrundkosten true 8 beispielErstbezug (nachErstbezug 96) 0 = .nein ∧
    antragZulaessig ⟨2019, 1, 1⟩ .spaetereUeberlassungGrundkosten true 11 beispielErstbezug (nachErstbezug 130) 0 = .ja ∧
    antragZulaessig ⟨2019, 1, 1⟩ .spaetereUeberlassungGrundkosten true 16 beispielErstbezug (nachErstbezug 190) 0 = .ja ∧
    antragZulaessig ⟨2019, 1, 1⟩ .spaetereUeberlassungGrundkosten false 16 beispielErstbezug (nachErstbezug 190) 0 = .nein := by
  decide +kernel

open WGG.Eigentum in
/-- **Frage:** Mein Nutzungsvertrag stammt aus 2021, meine geförderte Wohnung hat 70 m². Bei dieser späteren Überlassung habe ich 200 Euro
    je m² Grundkostenbeitrag gezahlt, die Förderung läuft, und ich bin österreichische Staatsbürgerin oder österreichischer
    Staatsbürger. Das Haus wurde vor 35 Jahren erstmals bezogen. Habe ich noch den Anspruch nach § 15c lit a WGG? **Antwort:** Nein, bei
    Verträgen ab dem 1. August 2019 besteht er nur bis zum Ablauf des 30. Jahres nach Erstbezug. Es bleibt ein Anspruch aus einem
    verbindlichen Angebot der Genossenschaft (lit b), wenn sie eines legt. (Bei einem Vertrag vor dem 1. August 2019 gäbe es die Grenze
    von 30 Jahren nicht.) Angenommen ist, dass die Förderung 2008 zugesichert wurde und die Grundkosten nicht zum überwiegenden Teil in
    den ersten Jahren neben dem Entgelt eingehoben wurden (§ 39 Abs 21a WGG). -/
theorem frage_nach_30_jahren :
    let o := { beispielObjekt with anlass := .spaetereUeberlassungGrundkosten }
    let u := { beispielUebertragung with stichtag := nachErstbezug 420 }
    let g : Option Grundlagen.Datum := some ⟨2008, 1, 1⟩
    let k : Option (Nat × Nat) := some (1000, 0)
    anspruch ⟨2021, 1, 1⟩ u o false .ja g k = ⟨.nein, .nein⟩ ∧ anspruch ⟨2021, 1, 1⟩ u o true .ja g k = ⟨.nein, .ja⟩ ∧
    anspruch ⟨2018, 1, 1⟩ u o false .ja g k = ⟨.ja, .nein⟩ := by
  decide +kernel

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
