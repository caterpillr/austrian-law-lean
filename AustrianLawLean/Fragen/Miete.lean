import AustrianLawLean.MRG.Anwendungsbereich
import AustrianLawLean.MRG.Mietzins
import AustrianLawLean.MRG.Eintritt
import AustrianLawLean.MRG.Kuendigung
import AustrianLawLean.MRG.Abloese
import AustrianLawLean.MRG.Wertsicherung

import AustrianLawLean.ABGB.BestandErhaltungZinsbefreiung
import AustrianLawLean.MRG.Gemeinschaftsanlagen
/-!
# Fragen: Miete

Beispielfragen an die Module von AP 9 (Mietrechtsgesetz, Richtwertgesetz, Mieten-Wertsicherungsgesetz).
Die Antworten gelten im Modell (siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Miete

/-! ## Mietzinsobergrenze im Neubau -/

open MRG.Anwendungsbereich in
/-- **Frage:** Das Haus mit zwölf Wohnungen, in dem meine Wohnung liegt, wurde aufgrund einer
    Baubewilligung vom März 2008 ohne öffentliche Mittel errichtet, ich habe 2010 gemietet. Gilt für meine
    Wohnung die Mietzinsobergrenze nach dem Richtwert (§ 16 MRG)?
    **Antwort:** Nein, das Haus liegt im Teilanwendungsbereich des MRG (§ 1 Abs 4 Z 1 MRG), dort gilt § 16
    nicht und der Mietzins ist frei vereinbar. Kündigungsschutz und Befristungsregeln (§§ 29 bis 36 MRG)
    gelten aber auch dort. -/
theorem neubau_2010_keine_mietzinsobergrenze :
    bereich { baubewilligungGebaeude := ⟨2008, 3, 1⟩, selbstaendigeObjekte := 12 } = .teil ∧
    gilt .teil .mietzins16 = some false ∧
    gilt .teil .befristungKuendigung29bis36 = some true := by
  decide

/-! ## Befristungsabschlag -/

open MRG.Mietzins in
/-- **Frage:** Der höchstzulässige Hauptmietzins meiner Altbauwohnung beträgt bei einem unbefristeten
    Vertrag 634,20 Euro im Monat. Mein Vertrag ist auf fünf Jahre befristet. Darf der Vermieter trotzdem
    die vollen 634,20 Euro verlangen?
    **Antwort:** Nein, bei einem befristeten Hauptmietvertrag vermindert sich der höchstzulässige
    Hauptmietzins um 25 vH (§ 16 Abs 7 MRG), also auf höchstens 475,65 Euro; den Mehrbetrag von
    158,55 Euro im Monat muss der Mieter nicht zahlen (§ 16 Abs 8 MRG). -/
theorem befristung_viertel_abschlag :
    befristungsabschlag 63420 = 47565 ∧ mehrzahlungMonat 63420 47565 = 15855 := by
  decide

/-! ## Eintritt nach dem Tod -/

open MRG.Eintritt in
/-- **Frage:** Meine Mutter, Hauptmieterin ihrer Wohnung (keine Seniorenwohnung), ist gestorben. Ich wohne
    seit meiner Geburt mit ihr in der Wohnung und habe ein dringendes Wohnbedürfnis. Trete ich in den
    Mietvertrag ein?
    **Antwort:** Ja, als Verwandte in absteigender Linie nach § 14 Abs 2 und 3 MRG, außer ich gebe dem
    Vermieter binnen 14 Tagen nach ihrem Tod bekannt, das Mietverhältnis nicht fortsetzen zu wollen.
    **Angenommen (Tatsachen/Voreinstellungen):** Gemeinsamer Haushalt (`gemeinsamerHaushalt := true`,
    Voreinstellung), keine Seniorenwohnung (`Wohnung := {}`), kein Verzicht binnen 14 Tagen im ersten
    Fall (`verzichtetBinnen14Tagen := false`).
    **Angenommen (Wertung):** `dringendesWohnbeduerfnis := .ja`; bleibt das dringende Wohnbedürfnis
    offen, liefert `trittEin` `offen` (nie `ja`). -/
theorem eintritt_nach_tod_der_mutter :
    trittEin {} { verhaeltnis := .verwandterAbsteigend, seitGeburt := true,
                  dringendesWohnbeduerfnis := .ja } = .ja ∧
    trittEin {} { verhaeltnis := .verwandterAbsteigend, seitGeburt := true,
                  dringendesWohnbeduerfnis := .ja, verzichtetBinnen14Tagen := true } = .nein ∧
    trittEin {} { verhaeltnis := .verwandterAbsteigend, seitGeburt := true } = .offen := by
  decide

/-! ## Kündigung wegen Eigenbedarf -/

open MRG.Kuendigung in
/-- **Frage:** Mein Vermieter hat das Miethaus vor sechs Jahren gekauft und will meine Wohnung jetzt für
    seine Tochter, die sie dringend braucht und für die der Nachteil aus dem Fortbestand des Mietvertrags
    unverhältnismäßig größer wäre als meiner. Eine Ersatzwohnung bietet er mir nicht an. Darf er wegen
    Eigenbedarf kündigen?
    **Antwort:** Nein, noch nicht: Wer ein Miethaus durch Rechtsgeschäft unter Lebenden erworben hat, kann
    sich auf diesen Kündigungsgrund (§ 30 Abs 2 Z 8 MRG) erst zehn Jahre nach dem Erwerb berufen
    (§ 30 Abs 3 MRG). Nach zehn Jahren wäre es möglich, und schon jetzt, wenn er mir eine Ersatzwohnung
    beschafft (Z 9); jedenfalls kann er nur gerichtlich kündigen (§ 33 Abs 1 MRG).
    **Angenommen (Tatsachen):** Vermieter ist zumindest Hälfteeigentümer (`mindestensHaelfteEigentum := true`,
    Voreinstellung), keine nach Wohnungseigentumsbegründung vermietete Eigentumswohnung
    (`eigentumswohnungNachBegruendung := false`), keine Ersatzbeschaffung außer im letzten Vergleichsfall
    (`ersatzWirdBeschafft := false`) sowie für `wichtigerGrund` kein Mietzinsrückstand, keine Weitergabe,
    Mieter lebt und keine weiteren Gründe (`weitere := []`).
    **Angenommen (Wertung):** `dringend := .ja` und `unverhaeltnismaessigGroessererNachteil := .ja`; für
    den Ausschluss sonstiger Kündigungsgründe in `wichtigerGrund` zusätzlich kein erheblich nachteiliger
    Gebrauch (`nein`), keine unverhältnismäßig hohe Gegenleistung (`nein`) und regelmäßige Verwendung
    (`ja`). Für die reinen Eigenbedarfsgründe Z 8 und Z 9 (`liegtVor`) sind die übrigen Wertungen
    unerheblich. -/
theorem eigenbedarf_nach_kauf :
    let e : Eigenbedarf :=
      { person := .verwandteAbsteigend, dringend := .ja
        unverhaeltnismaessigGroessererNachteil := .ja, jahreSeitErwerbUnterLebenden := some 6 }
    let basis : Lage :=
      { erheblichNachteiligerGebrauch := .nein, unverhaeltnismaessigHoheGegenleistung := .nein,
        regelmaessigVerwendet := .ja }
    liegtVor { eigenbedarf := e } .z8 = .nein ∧
    liegtVor { eigenbedarf := e } .z9 = .nein ∧
    wichtigerGrund { basis with eigenbedarf := e } = .nein ∧
    wichtigerGrund { eigenbedarf := { e with jahreSeitErwerbUnterLebenden := some 10 } } = .ja ∧
    wichtigerGrund { eigenbedarf := { e with ersatzWirdBeschafft := true } } = .ja ∧
    formWirksam .vermieter .schriftlich = false := by
  decide

/-! ## Ablöse für die Küche -/

open MRG.Abloese in
/-- **Frage:** Der Vormieter verlangt von mir als neuem Mieter 2 500 Euro für seine Küche, die 1 500 Euro
    wert ist, dazu 200 Euro tatsächliche Übersiedlungskosten. Darf er 2 500 Euro verlangen?
    **Antwort:** Nein, er darf höchstens 1 700 Euro verlangen. Eine Ablöse ist nur bis zur gleichwertigen
    Gegenleistung (Wert der Küche) zuzüglich tatsächlicher Übersiedlungskosten zulässig (§ 27 Abs 1 Z 1
    MRG); die 800 Euro darüber sind ungültig und können samt Zinsen zurückgefordert werden (§ 27 Abs 3
    MRG), der Anspruch verjährt erst nach zehn Jahren. -/
theorem abloese_kueche :
    let v : Vereinbarung :=
      { art := .uebernahmeAbloese, leistung := 250000, gegenleistung := 150000
        uebersiedlungskosten := 20000 }
    zulaessigerBetrag v = some 170000 ∧ verbotenerBetrag v = some 80000 ∧ verjaehrungJahre true = 10 := by
  decide

/-! ## Wertsicherung -/

open MRG.Wertsicherung in
/-- **Frage:** Mein Altbau-Wohnungsmietvertrag (Mietzinsbeschränkungen des MRG) ist an den Verbraucherpreis-
    index gebunden. Dessen durchschnittliche Veränderung im Jahr 2025 betrug (angenommen) 3,6 Prozent.
    Darf der Vermieter meine Miete von 475 Euro am 1. April 2026 um mehr als 1 Prozent erhöhen?
    **Antwort:** Nein, bei Mietzinsbeschränkungen des MRG ist die Veränderung für das Jahr 2025 nur mit
    höchstens einem Prozent zu berücksichtigen (§ 1 Abs 3 Mieten-Wertsicherungsgesetz); die Miete steigt
    auf höchstens 479,75 Euro. Ohne diese Beschränkung blieben nach der Halbierung über drei Prozent
    3,3 Prozent. -/
theorem wertsicherung_2026_hoechstens_ein_prozent :
    wirksameVeraenderung 2025 360 true = 100 ∧ valorisiere 47500 100 = 47975 ∧
    wirksameVeraenderung 2025 360 false = 330 := by
  decide

/-! ## Heizung und Aufzug -/

/-- **Frage:** Die Heizung in Ihrer Mietwohnung fällt im Winter aus. Dürfen Sie weniger Miete zahlen?
    **Antwort:** Ja, wenn Sie den Ausfall nicht verschuldet und nicht hingenommen haben. Melden Sie ihn sofort dem Vermieter,
    sonst gibt es keine Minderung, außer er weiß es schon (§§ 1096, 1097 ABGB). Die Miete sinkt für die Dauer und im
    Ausmaß der Einschränkung (§ 1096 ABGB). Auf dieses Recht können Sie bei einer Wohnung nicht im Voraus verzichten. Wie hoch
    der Abzug ist, hängt vom Einzelfall ab. -/
theorem frage_heizung_ausgefallen :
    ABGB.BestandErhaltungZinsbefreiung.befreitDemGrunde false .ja .ja .nein .ja .nein .nein = .ja ∧
    ABGB.BestandErhaltungZinsbefreiung.befreitDemGrunde false .ja .ja .nein .nein .nein .nein = .nein ∧
    ABGB.BestandErhaltungZinsbefreiung.verzichtWirksam true true true = .nein := by
  decide

/-- **Frage:** Sie dürfen den Aufzug in Ihrem Haus benützen, tun es aber nie. Müssen Sie trotzdem Aufzugkosten zahlen?
    **Antwort:** Ja, in einer Wohnung, für die das MRG voll gilt. Es kommt auf Ihr Recht zur Benützung an, nicht auf den
    Gebrauch (§ 24 MRG). Ihr Anteil richtet sich
    grundsätzlich nach der Nutzfläche. -/
theorem frage_aufzug_nie_benuetzt :
    MRG.Gemeinschaftsanlagen.anteil .voll false true false false 60 600 300000 = some 30000 := by
  decide

/-! ## Betriebskostenabrechnung -/

/-- **Frage:** Ihr Vermieter rechnet die Betriebskosten pauschal ab, hat die Abrechnung für das Vorjahr im Haus aufgelegt und
    lässt Sie in die Belege schauen. Im Mai schickt er Ihnen eine Nachzahlung. Müssen Sie zahlen?
    **Antwort:** Ja, wenn das MRG für Ihre Wohnung voll gilt und Sie zum übernächsten Zinstermin nach der Abrechnung noch
    Mieter sind. Ein bloßes Schreiben ohne Auflage und Belegeinsicht genügt nicht (OGH RS0070049). Fällig ist die
    Nachzahlung erst an diesem Termin (§ 21 Abs 3 MRG). -/
theorem frage_betriebskosten_nachzahlung :
    MRG.Gemeinschaftsanlagen.geltendMitPauschale .voll ⟨2028, 3, 1⟩ ⟨2029, 5, 15⟩ .ja .ja = .ja ∧
    MRG.Gemeinschaftsanlagen.geltendMitPauschale .voll ⟨2028, 3, 1⟩ ⟨2029, 5, 15⟩ .nein .nein = .nein ∧
    MRG.Gemeinschaftsanlagen.saldoTrifft .voll ⟨2029, 5, 15⟩ 5 ⟨2020, 1, 1⟩ none = .ja ∧
    MRG.Gemeinschaftsanlagen.saldoTermin ⟨2029, 5, 15⟩ 5 = ⟨2029, 7, 5⟩ := by
  decide +kernel

/-- **Frage:** Ihr Vermieter legt erst im Februar 2029 eine Abrechnung mit Betriebskosten, die 2027 fällig waren. Müssen Sie
    nachzahlen? **Antwort:** Nein, wenn das MRG für Ihre Wohnung voll gilt. Bei einer Pauschale muss der Vermieter die Kosten
    grundsätzlich bis Ende 2028 geltend machen, hier bis 2. Jänner 2029, weil der 31. Dezember 2028 ein Sonntag ist
    (§ 21 Abs 3 MRG). -/
theorem frage_betriebskosten_zu_spaet :
    MRG.Gemeinschaftsanlagen.geltendMitPauschale .voll ⟨2027, 3, 1⟩ ⟨2029, 2, 1⟩ .ja .ja = .nein ∧
    MRG.Gemeinschaftsanlagen.geltendMitPauschale .voll ⟨2027, 3, 1⟩ ⟨2029, 1, 2⟩ .ja .ja = .ja := by
  decide +kernel

end AustrianLawLean.Fragen.Miete
