import AustrianLawLean.ElWG.Lieferung
import AustrianLawLean.ElWG.Versorgung
import AustrianLawLean.ElWG.Eigenerzeugung

/-!
# Fragen: Strom und Energie

Beispielfragen an die Module von AP 41. Die Antworten gelten im Modell (siehe Dateikopf der Module).
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Strom

/-! ## Preiserhöhung -/

open ElWG.Lieferung in
/-- **Frage:** Mein Stromlieferant schreibt mir heute, dass der Preis in drei Wochen steigt. Ich habe
    einen unbefristeten Vertrag, der seit drei Monaten läuft, und im Brief steht kein Grund. Darf er das?
    **Antwort:** Nein, nach dem ElWG braucht eine Preiserhöhung eine Mitteilung mit Anlass, Voraussetzungen,
    Umfang und Zeitpunkt (sonst ist sie unwirksam, § 21 Abs 5), mindestens einen Monat Vorlauf (Abs 2) und
    sie darf bei Haushalten frühestens sechs Monate nach Lieferbeginn wirksam werden (Abs 3). Nur geänderte
    Steuern und Abgaben darf er sofort weitergeben (Abs 6). Ob die Erhöhung angemessen ist (Abs 3 Satz 2), eine Wertung, bleibt
    hier offen: Die drei Mängel stehen auch so fest. -/
theorem frage_preiserhoehung :
    maengel { geschuetzt := true, unbefristet := true, mitteilungVollstaendig := false,
              monateVorWirksamkeit := 0, monateSeitLetzterAenderung := 3,
              angemessen := .offen } =
      [.mitteilungUnvollstaendig, .mitteilungZuSpaet, .erhoehungZuFrueh] ∧
    maengel { geschuetzt := true, unbefristet := true, steuerAbgabe := true,
              mitteilungVollstaendig := false, monateVorWirksamkeit := 0,
              monateSeitLetzterAenderung := 3, angemessen := .offen } = [] := by
  decide

/-! ## Kündigung -/

open ElWG.Lieferung in
/-- **Frage:** Ich habe als Haushalt einen Stromvertrag mit 24 Monaten Bindung. Kann ich nach einem Jahr
    mit zwei Wochen Frist kündigen?
    **Antwort:** Ja, bei vereinbarter Bindungsfrist ist die ordentliche Kündigung spätestens zum Ende des
    ersten Vertragsjahres möglich und danach mit zwei Wochen Frist (§ 24 ElWG). Der Lieferant braucht
    dagegen zumindest acht Wochen. -/
theorem frage_bindung :
    fruehesteKuendigungMonate (some 24) = 12 ∧ fristKundeWochen = 2 ∧ fristLieferantWochen = 8 := by
  decide

/-! ## Ratenzahlung -/

open ElWG.Lieferung in
/-- **Frage:** Meine Stromjahresrechnung hat eine Nachzahlung ergeben, die ich nicht auf einmal zahlen
    kann. Kann ich Raten verlangen, und wie lange?
    **Antwort:** Ja, als Haushalt haben Sie Anspruch auf Ratenzahlung bis zu 12 Monaten, in begründeten
    Fällen bis zu 18 Monaten (§ 28 Abs 1 ElWG). Bei einer Nachzahlung aus einer Monatsrechnung sind es
    höchstens sechs Monate und nur einmal im Jahr. -/
theorem frage_raten :
    ratenMonate true .jahr false false = some 12 ∧ ratenMonate true .jahr true false = some 18 ∧
    ratenMonate true .monat false false = some 6 ∧ ratenMonate true .monat false true = none := by
  decide

/-! ## Abschaltung -/

open ElWG.Versorgung in
/-- **Frage:** Der Netzbetreiber hat mich wegen unbezahlter Stromrechnungen einmal per Brief gemahnt und
    will jetzt abschalten. Alle Mahnungen kamen ohne Hinweise. Darf er das?
    **Antwort:** Nein, der Netzbetreiber muss zumindest zweimal mahnen, jeweils mit mindestens zwei Wochen
    Nachfrist, die zweite Mahnung muss die Folgen und Kosten nennen, die letzte muss eingeschrieben sein,
    und jede muss auf Wechsel, Ratenzahlung, Grundversorgung und Beratungsstellen hinweisen (§ 34 Abs 1
    ElWG). Ausgenommen sind Fälle der Vertragsbeendigung durch Kündigung oder Zeitablauf und
    missbräuchliches Verhalten (Abs 2). -/
theorem frage_abschaltung_mahnung :
    hindernisse true false false
      { mahnungen := 1, kuerzesteNachfristTage := 21, zweiteMahnungMitFolgen := false,
        letzteEingeschrieben := true, hinweiseBeiJederMahnung := false,
        tageSeitLetzterMahnung := 21 } =
      [.zuWenigeMahnungen, .folgenInfoFehlt, .hinweiseFehlen] := by
  decide

open ElWG.Versorgung in
/-- **Frage:** Alle Mahnungen waren korrekt, die Frist ist abgelaufen. Darf der Netzbetreiber den Strom am
    Donnerstag, dem 24. Dezember abschalten, weil danach der Feiertag ist?
    **Antwort:** Nein, Abschaltungen bei Haushalten und Kleinunternehmen dürfen nicht am letzten Arbeitstag
    vor Wochenenden oder gesetzlichen Feiertagen erfolgen (§ 34 Abs 3 ElWG). Am Montag danach wäre es
    nach dieser Bestimmung nicht verboten. -/
theorem frage_abschaltung_feiertag :
    hindernisse true false true
      { mahnungen := 2, kuerzesteNachfristTage := 21, zweiteMahnungMitFolgen := true,
        letzteEingeschrieben := true, hinweiseBeiJederMahnung := true,
        tageSeitLetzterMahnung := 21 } = [.verbotenerTag] ∧
    hindernisse true false false
      { mahnungen := 2, kuerzesteNachfristTage := 21, zweiteMahnungMitFolgen := true,
        letzteEingeschrieben := true, hinweiseBeiJederMahnung := true,
        tageSeitLetzterMahnung := 21 } = [] := by
  decide

/-! ## Photovoltaik -/

open ElWG.Eigenerzeugung in
/-- **Frage:** Ich baue im Juli 2027 eine neue PV-Anlage mit 5 kW aufs Dach und stelle zusätzlich ein
    Balkonkraftwerk mit 600 W auf. Muss die Anlage für den Netzbetreiber steuerbar sein?
    **Antwort:** Ja bei der 5-kW-Anlage: Neue Anlagen mit netzwirksamer Leistung ab 3,68 kW müssen seit
    1. Juni 2026 mit einer technischen Einrichtung zur Steuerbarkeit ausgestattet sein (§ 76 Abs 1 ElWG).
    Nein beim Balkonkraftwerk: Anlagen bis 0,8 kW sind Kleinsterzeugungsanlagen, für die diese Pflicht
    nicht gilt und die keinen eigenen Zählpunkt bekommen, außer auf Antrag (§ 77). -/
theorem frage_pv_steuerbar :
    steuerbarkeitPflicht 5000 true (monat 2027 7) = true ∧
    steuerbarkeitPflicht 600 true (monat 2027 7) = false ∧
    eigenerZaehlpunkt 600 false = some false ∧ eigenerZaehlpunkt 600 true = some true := by
  decide

end AustrianLawLean.Fragen.Strom
