import AustrianLawLean.HbG.Geltung
import AustrianLawLean.HbG.Entgelt
import AustrianLawLean.HbG.Beendigung
import AustrianLawLean.HbG.Dienstverhinderung
import AustrianLawLean.HbG.Entlassung
import AustrianLawLean.HbG.Raeumung
import AustrianLawLean.HbG.Pflichten
import AustrianLawLean.HbG.Dienste
import AustrianLawLean.HbG.Verguetung

/-!
# Fragen: Hausbesorger (Hausbesorgergesetz)

Beispielfragen an die Module `HbG.Geltung`, `HbG.Entgelt`, `HbG.Beendigung`, `HbG.Dienstverhinderung`, `HbG.Entlassung`,
`HbG.Raeumung`, `HbG.Pflichten`, `HbG.Dienste` und `HbG.Verguetung`. Die Antworten gelten im Modell (siehe Dateikopf
der Module). **Zeitbezug:** Das Gesetz gilt nur für Dienstverträge, die vor dem 1. Juli 2000 geschlossen wurden (§ 31 Abs 5); wer
im Dezember 2026 noch darunter fällt, ist also seit mindestens 26 Jahren im Dienst. Die Fragen gehen von solchen Altverträgen aus und rechnen
mit dem Stand 2026. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Hausbesorger

/-! ## Hausbesorger: Geltung, Krankenstand, Urlaub, Kündigung und Räumung -/

open HbG.Geltung in
/-- **Frage:** Ich reinige als Hausbesorger ein Wohnhaus, warte es und beaufsichtige es im Auftrag des Eigentümers gegen Entgelt, mein
    privatrechtlicher Dienstvertrag wurde am 30. Juni 2000 geschlossen. Gilt für mich noch das Hausbesorgergesetz, und gilt es auch
    für den Vertrag, den mein Nachbar am 1. Juli 2000 geschlossen hat? **Antwort:** Ja für mich, Nein für den Nachbarn: Nach § 31
    Abs 5 HbG ist das Gesetz auf Dienstverhältnisse, die nach dem 30. Juni 2000 abgeschlossen werden, nicht mehr anzuwenden. -/
theorem frage_stichtag :
    pruefen { abgeschlossenAm := ⟨2000, 6, 30⟩, privatrechtlich := true, reinhaltung := true, wartung := true, beaufsichtigung := true,
              imAuftragDesEigentuemers := true, ausnahme := none } = .gilt ∧
    pruefen { abgeschlossenAm := ⟨2000, 7, 1⟩, privatrechtlich := true, reinhaltung := true, wartung := true, beaufsichtigung := true,
              imAuftragDesEigentuemers := true, ausnahme := none } = .nachStichtagGeschlossen := by
  decide

open HbG.Entgelt in
/-- **Frage:** Ich bin seit 1990 Hausbesorger (Dienstvertrag von 1990, seither ununterbrochen). Behalte ich 2026 bei einem
    Arbeitsunfall länger das volle Entgelt als bei einer Krankheit? **Antwort:** Nein, kürzer: Nach 25 Jahren sind es bei Krankheit
    zwölf Wochen volles Entgelt (§ 14 Abs 1 Satz 2 HbG, danach vier Wochen das halbe), bei Arbeitsunfall oder Berufskrankheit nach
    15 Jahren nur zehn Wochen (§ 14 Abs 4). Länger als bei Krankheit war es beim Arbeitsunfall nur in den ersten fünf Dienstjahren
    (acht gegen sechs Wochen). Das gilt für Dienstverträge vor dem 1. Juli 2000. -/
theorem frage_krankenstand :
    volleWochenKrankheit 36 = 12 ∧ volleWochenUnfall 36 = 10 ∧ volleWochenUnfall 36 < volleWochenKrankheit 36 := by
  decide

open HbG.Entgelt in
/-- **Frage:** Mein Dienstvertrag als Hausbesorger stammt aus dem Jahr 1998. Habe ich 2026 sechs Wochen Urlaub im Jahr?
    **Antwort:** Ja, 42 Kalendertage (sechs Wochen): Nach 25 Dienstjahren tritt an die Stelle der 36 Werktage des § 2 UrlG ein Ausmaß
    von 42 Kalendertagen (§ 15 Abs 1 HbG); vor 25 Dienstjahren waren es 35 Kalendertage (fünf Wochen). **Annahme:** keine
    Vordienstzeiten, die schon früher zu 25 Jahren geführt hätten. Das gilt für Dienstverträge vor dem 1. Juli 2000. -/
theorem frage_urlaub : urlaubKalendertage (28 * 12) = 42 ∧ urlaubKalendertage 299 = 35 := by decide

open HbG.Beendigung in
/-- **Frage:** Ich bin seit 1995 Hausbesorger. Mein Hauseigentümer will mir kündigen. Muss er eine längere Frist einhalten, als
    ich sie hätte, wenn ich kündige? **Antwort:** Ja: Seine Frist beträgt nach zehnjähriger Dauer des Dienstverhältnisses drei Monate
    (vorher sechs Wochen), meine einen Monat (§ 18 Abs 4 HbG); gekündigt wird jeweils zum Ende eines Kalendermonats (§ 18 Abs 3).
    Vertraglich verlängerte Fristen (§ 18 Abs 5) sind nicht angenommen. Das gilt für Dienstverträge vor dem 1. Juli 2000. -/
theorem frage_kuendigungsfrist :
    gesetzlicheFrist .hauseigentuemer 31 = .monate 3 ∧ gesetzlicheFrist .hausbesorger 31 = .monate 1 ∧
    (gesetzlicheFrist .hausbesorger 31).maxTage < (gesetzlicheFrist .hauseigentuemer 31).minTage := by decide

open HbG.Beendigung in
/-- **Frage:** Ich bin Hausbesorger mit einem Dienstvertrag von 1992 und habe eine Dienstwohnung. Der Hauseigentümer kündigt, nennt keinen Grund und bietet mir gleichzeitig eine andere
    Wohnung an; ob sie entspricht, ist noch nicht entschieden. Darf er kündigen? **Antwort:** Offen: Ohne erheblichen Grund hängt es
    nach § 18 Abs 6 und 7 HbG davon ab, ob die Ersatzwohnung entspricht; steht ein erheblicher Grund fest (etwa Untreue), ist die
    Kündigung zulässig, auch wenn die Ersatzwohnung offen ist. Ob meine Wohnbedürfnisse anderweitig gedeckt sind, ändert nichts. Das gilt für Dienstverträge vor dem 1. Juli 2000. -/
theorem frage_ersatzwohnung :
    pruefen { wirksamVerzichtetAufDienstwohnung := false, wohnbeduerfnisAnderweitigGedeckt := false, gruende := [] } =
      .ersatzwohnungOffen ∧
    pruefen { wirksamVerzichtetAufDienstwohnung := false, wohnbeduerfnisAnderweitigGedeckt := true, gruende := [] } =
      .ersatzwohnungOffen ∧
    pruefen { wirksamVerzichtetAufDienstwohnung := false, wohnbeduerfnisAnderweitigGedeckt := false, gruende := [.untreue] } =
      .zulaessigMitGrund .untreue := by
  decide

open HbG.Beendigung in
/-- **Frage:** Mein Vater war seit 1985 ohne Unterbrechung Hausbesorger in unserem Haus und ist 2026 gestorben. Dürfen wir länger als einen Monat in der
    Dienstwohnung bleiben? **Antwort:** Ja, drei Monate, weil das Dienstverhältnis ohne Unterbrechung zehn Jahre (hier 41) gedauert hat;
    verrichten wir die Hausbesorgerdienste weiter, fünf Monate (§ 24 Abs 2 und 3 HbG), jeweils gerechnet ab dem Todestag (§ 24 Abs 4).
    Die Räumungsfrist kann gerichtlich verlängert werden (§ 24 Abs 4). Das gilt für Dienstverträge vor dem 1. Juli 2000. -/
theorem frage_tod :
    raeumungsfristTodMonate 41 false = 3 ∧ raeumungsfristTodMonate 41 true = 5 := by decide

open HbG.Dienstverhinderung in
/-- **Frage:** Ich bin als Hausbesorger seit mehr als 25 Jahren im Dienst und seit fünf Wochen krank (Vertrag vor dem
    1. Juli 2000, Arbeitsjahr ab 2026); die Verletzung habe ich mir in der Freizeit (kein
    Arbeitsunfall) selbst grob fahrlässig zugezogen. Bekomme ich trotzdem das
    volle Entgelt? **Antwort:** Nein: Bei vorsätzlich oder grob fahrlässig herbeigeführter Krankheit behält der
    Hausbesorger nach § 14 Abs 1 HbG den Anspruch nicht. Ohne grobe Fahrlässigkeit wären es in der fünften Woche 100 %. Das gilt für Dienstverträge vor dem 1. Juli 2000. -/
theorem frage_grobe_fahrlaessigkeit :
    entgelt ⟨.krankheit, true, .ja, ⟨2026, 1, 1⟩, 26, 5⟩ = .prozent 0 ∧
    entgelt ⟨.krankheit, true, .nein, ⟨2026, 1, 1⟩, 26, 5⟩ = .prozent 100 := by decide

open HbG.Dienstverhinderung in
/-- **Frage:** Ich bin als Hausbesorger krank und habe selbst eine Vertretung bezahlt (1 200 Euro, mein durchschnittliches
    Monatsentgelt für den Zeitraum sind 1 000 Euro). Muss mir der Hauseigentümer alles ersetzen? **Antwort:** Nein: höchstens
    1 000 Euro (§ 17 Abs 2 HbG: bis zum Höchstausmaß des durchschnittlichen Monatsbruttoentgelts). Das gilt für Dienstverträge vor dem 1. Juli 2000. -/
theorem frage_vertretungskosten : vertretungskostenErsatz .krankheitOderUnfall 120000 100000 = some 100000 := by decide

open HbG.Dienstverhinderung in
/-- **Frage:** Ich gehe 2026 als Hausbesorgerin in Karenz. Muss ich selbst für eine Vertretung sorgen? **Antwort:** Nein: Während
    der Karenz hat der Hauseigentümer auf seine Kosten für eine Vertretung zu sorgen; mein Anspruch auf die Dienstwohnung bleibt
    (§ 17 Abs 3 HbG). Entgelt nach §§ 7 und 12 entfällt (§ 14b Abs 1). Das gilt für Dienstverträge vor dem 1. Juli 2000. -/
theorem frage_karenz :
    vertretungSorgt ⟨2026, 3, 1⟩ .karenz false = some .hauseigentuemer ∧
    entfaellt14b ⟨2026, 3, 1⟩ .karenz .entgelt = some .entfaellt := by decide

open HbG.Entlassung in
/-- **Frage:** Der Sohn, der in meiner Dienstwohnung wohnt, hat im Stiegenhaus Sachen eines Mieters mutwillig beschädigt (strafbar, nicht geringfügig). Ist das ohne
    Weiteres mein Entlassungsgrund? **Antwort:** Nein: Das Verhalten von Personen in der Wohnung steht meinem nur gleich, soweit ich
    nach Aufforderung des Hauseigentümers die mir mögliche Abhilfe unterließ (§ 20 Z 2 HbG). Ein anderer wichtiger Grund bleibt
    möglich; die Entlassung ist also nicht ausgeschlossen. Das gilt für Dienstverträge vor dem 1. Juli 2000. -/
theorem frage_mitbewohner :
    z2 (.mitbewohner false false) .eigentum .hausbewohner .ja .nein = .nein ∧
    z2 (.mitbewohner true true) .eigentum .hausbewohner .ja .nein = .ja ∧
    entlassungsgrund [.angriff (.mitbewohner false false) .eigentum .hausbewohner .ja .nein] = .offen := by decide

open HbG.Entlassung in
/-- **Frage:** Ich habe den Hauseigentümer am 2. März 2026 zur Zahlung eines fälligen Entgelts aufgefordert; er zahlt erst am
    11. März. War damit ein Austrittsgrund erfüllt? **Antwort:** Ja: Die Zahlung liegt nach den acht Tagen (§ 21 Z 2 HbG, letzter Tag
    war der 10. März), ein Beispiel des § 21. Ob ein Austritt nach der Zahlung noch zulässig ist, prüft das Modell nicht. Das gilt für Dienstverträge vor dem 1. Juli 2000. -/
theorem frage_hausbesorger_verzug :
    austrittsgrund [.zahlungsverzug true ⟨2026, 3, 2⟩ (some ⟨2026, 3, 11⟩) ⟨2026, 4, 1⟩] = .ja := by decide

open HbG.Raeumung in
/-- **Frage:** Mein Hauseigentümer hat mir die Wohnungskündigung am 2. März 2026 gerichtlich zustellen lassen. Habe ich vier
    Wochen Zeit für Einwendungen? **Antwort:** Nein: nach § 22 Abs 2 HbG sind es 14 Tage, letzter Tag ist hier der 16. März. Das gilt für Dienstverträge vor dem 1. Juli 2000. -/
theorem frage_einwendungen :
    einwendungenRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 16⟩ = some .ja ∧
    einwendungenRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 30⟩ = some .nein := by decide

open HbG.Raeumung in
/-- **Frage:** Ich wurde entlassen. Die Räumungsfrist läuft am 30. April 2026 ab. Kann das Gericht sie bis Ende Juni verlängern?
    **Antwort:** Nein: bei einer Entlassung höchstens um vier Wochen, also bis zum 28. Mai (§ 23 Abs 3 HbG). Den Antrag müssen Sie spätestens vier Tage vor Ablauf der Räumungsfrist stellen (§ 23 Abs 2). Voraussetzung ist, dass Sie keinen oder nur einen offenbar unzulänglichen Ersatz für die Wohnung finden und die Umstände die Verzögerung ohne unverhältnismäßige Nachteile für Haus, Eigentümer und Bewohner zulassen (§ 23 Abs 1). Das gilt für Dienstverträge vor dem 1. Juli 2000. -/
theorem frage_verlaengerung_entlassung :
    terminZulaessig .entlassung ⟨2026, 4, 30⟩ ⟨2026, 6, 30⟩ = some false ∧
    terminZulaessig .entlassung ⟨2026, 4, 30⟩ ⟨2026, 5, 28⟩ = some true := by decide

open HbG.Pflichten in
/-- **Frage:** Muss ich als Hausbesorger die Stiegenhausfenster putzen, auch wenn mir kein Sicherheitsgürtel zur Verfügung
    gestellt wird? **Antwort:** Nein: § 4 Abs 1 Z 1 lit d HbG verlangt ihn als Voraussetzung. Mit allen Voraussetzungen ist
    dreimal jährlich zu putzen. Das gilt für Dienstverträge vor dem 1. Juli 2000. -/
theorem frage_fenster :
    fensterputzenJaehrlich ⟨true, true, true, false, true, true⟩ = none ∧
    fensterputzenJaehrlich ⟨true, true, true, true, true, true⟩ = some 3 := by decide

open HbG.Pflichten in
/-- **Frage:** Mein Hauseigentümer will eine Kaution, obwohl ich keine Miete einhebe. Darf er das? **Antwort:** Nein: Ohne
    Vereinbarung über das Mietzinsinkasso ist es verboten, und Geleistetes kann ich jederzeit zurückfordern (§ 26 HbG). Das gilt für Dienstverträge vor dem 1. Juli 2000. -/
theorem frage_hausbesorger_kaution :
    sicherstellungZulaessig false 100000 0 true = .nein ∧ rueckforderbar (sicherstellungZulaessig false 100000 0 true) = .ja := by
  decide

open HbG.Dienste in
/-- **Frage:** Muss ich als Hausbesorger ohne besondere Vereinbarung auch die Wege zwischen den Grünflächen auf dem Grundstück bei
    Glatteis streuen? **Antwort:** Nein: Nach dem OGH (RS0062910) kann die Pflicht für Verkehrsflächen innerhalb der Liegenschaft nur
    durch besondere Vereinbarung nach § 4 Abs 3 HbG begründet werden. Den Gehsteig schulden Sie dagegen, soweit ihn § 93 Abs 1 StVO erfasst. Das gilt für
    Dienstverträge vor dem 1. Juli 2000. -/
theorem frage_innenwege :
    gehsteigpflicht .winterdienstInnenwege true false = .keine ∧ gehsteigpflicht .umfang93Abs1 true false = .gesetzlich := by
  decide

open HbG.Dienste in
/-- **Frage:** Gehört die Wartung der Zentralheizung zu meinem normalen Entgelt? **Antwort:** Nein: Sie ist eine andere
    Dienstleistung nach § 4 Abs 3 HbG (OGH RS0062947), muss ausdrücklich vereinbart werden und ist besonders zu entlohnen. Das gilt für
    Dienstverträge vor dem 1. Juli 2000. -/
theorem frage_heizung :
    einordnung .zentralheizung = .zusatzdienst ∧ leistungspflicht .zentralheizung .keine = .nein := by decide

open HbG.Dienste in
/-- **Frage:** Kann ich als Mieterin in einem Haus mit Hausbesorger drei Haustorschlüssel für meinen Haushalt verlangen?
    **Antwort:** Ja, wenn Sie die berechtigte Benützerin sind und drei Schlüssel erforderlich sind: gegen eine Sicherstellung in
    Höhe der Anschaffungskosten (§ 5 Abs 3 HbG), bei 15 Euro je Schlüssel also 45 Euro. Ob § 5 auf das Haus anzuwenden ist, hängt
    davon ab, dass dort ein Hausbesorger-Dienstverhältnis von vor dem 1. Juli 2000 besteht. -/
theorem frage_haustorschluessel :
    schluesselanspruch ⟨2026, 12, 26⟩ .haustor true true false false 3 1500 = some (.gegenSicherstellung 4500) := by decide

open HbG.Verguetung in
/-- **Frage:** Ich putze die Stiegen und bekomme zum Entgelt einen Materialkostenersatz. Zählt er beim Urlaubszuschuss mit?
    **Antwort:** Nein: Er ist nach § 8 HbG kein Bestandteil des Entgelts, und der Urlaubszuschuss richtet sich nach dem Entgelt (§ 7
    Abs 2). Für Lohnsteuer und Sozialversicherung sieht der VwGH das anders (dort zählt er). Das gilt für Dienstverträge vor dem 1. Juli 2000. -/
theorem frage_materialkosten :
    entgeltSumme [(.entgeltanteil, 30000), (.materialkostenersatz, 1200)] = 30000 ∧
    auszahlung [(.entgeltanteil, 30000), (.materialkostenersatz, 1200)] = 31200 := by decide

open HbG.Verguetung in
/-- **Frage:** Ich wohne längst woanders und habe nie schriftlich auf die Dienstwohnung verzichtet. Ist mein Anspruch darauf weg?
    **Antwort:** Nein: § 13 Abs 5 HbG verlangt einen schriftlichen Verzicht. Ein Ersatzentgelt nach Abs 6 gibt es ohne wirksamen Verzicht
    nicht. Das gilt für Dienstverträge, die vom 1. Juli 1970 bis 30. Juni 2000 geschlossen wurden (§ 31 Abs 5). -/
theorem frage_dienstwohnung_ohne_verzicht :
    verzicht ⟨1990, 4, 1⟩ .ja false = .nein ∧ ersatzentgelt (verzicht ⟨1990, 4, 1⟩ .ja false) 19600 = .keines := by decide

open HbG.Verguetung in
/-- **Frage:** Gilt für das Sperrgeld seit Juli 2011 automatisch ein Mindestlohntarif statt der Verordnung des Landes?
    **Antwort:** Nein: Die Verordnung bleibt, bis eine Änderung des Mindestlohntarifs das Sperrgeld regelt; diese darf frühestens am
    1. Jänner 2012 in Kraft treten (§ 31 Abs 7 und 8 HbG). Ob es inzwischen eine gibt, hat das Modell nicht geprüft. Dass das
    Sperrgeld für sich abgelöst wird, ist eine Lesart. Das gilt für Dienstverträge vor dem 1. Juli 2000. -/
theorem frage_sperrgeld_quelle :
    festsetzung ⟨2026, 12, 26⟩ none = some .verordnungLandeshauptmann ∧
    festsetzung ⟨2026, 12, 26⟩ (some ⟨2012, 1, 1⟩) = some .mindestlohntarif := by decide

end AustrianLawLean.Fragen.Hausbesorger
