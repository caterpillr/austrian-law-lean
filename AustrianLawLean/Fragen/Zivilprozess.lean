import AustrianLawLean.JN.Besetzung
import AustrianLawLean.JN.RichterAblehnung
import AustrianLawLean.JN.Zustaendigkeit
import AustrianLawLean.ZPO.Verfahrensgang
import AustrianLawLean.ZPO.Kosten
import AustrianLawLean.ZPO.Verfahrenshilfe
import AustrianLawLean.GGG.Pauschalgebuehr
import AustrianLawLean.GGG.Gebuehrenfreiheit
import AustrianLawLean.GGG.Streitgenossen
import AustrianLawLean.GGG.TarifAusserstreit
import AustrianLawLean.GGG.TarifGrundbuch
import AustrianLawLean.GGG.TarifBeglaubigung
import AustrianLawLean.GGG.Zahlungspflicht
import AustrianLawLean.JN.Delegation
import AustrianLawLean.JN.Zustaendigkeitsdauer
import AustrianLawLean.JN.Zustaendigkeitspruefung
import AustrianLawLean.ZPO.Prozesseinreden260
import AustrianLawLean.ZPO.Klage226

/-!
# Fragen: Zivilprozess und Gerichtskosten

Beispielfragen an die Module zu JN, ZPO und GGG. Die Antworten gelten im Modell (siehe Dateikopf
der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Zivilprozess

/-! ## Welches Gericht ist zuständig? -/

open JN.Zustaendigkeit in
/-- **Frage:** Ich klage meinen Nachbarn auf 12 000 Euro Schadenersatz und verlange dazu noch 3 500 Euro
    Zinsen. Kommt die Klage zum Bezirksgericht, obwohl das zusammen mehr als 15 000 Euro sind?
    **Antwort:** Ja, Zinsen und Kosten, die als Nebenforderungen geltend gemacht werden, bleiben bei der
    Berechnung des Streitwerts unberücksichtigt (§ 54 Abs 2 JN); es zählen 12 000 Euro, und bis
    einschließlich 15 000 Euro gehören vermögensrechtliche Streitigkeiten vor das Bezirksgericht (§ 49
    Abs 1 JN). Mit 15 000,01 Euro Hauptforderung wäre es ein Gerichtshof erster Instanz. -/
theorem zustaendigkeit_zinsen_zaehlen_nicht :
    sachlichZustaendig none false (streitwert 1200000 350000) = .bezirksgericht ∧
    sachlichZustaendig none false (streitwert 1500001 0) = .gerichtshofErsterInstanz := by
  decide

/-! ## Anwaltspflicht -/

open ZPO.Verfahrensgang in
/-- **Frage:** Ich will vor dem Bezirksgericht 4 800 Euro Werklohn einklagen. Muss ich einen Anwalt
    nehmen? Und wenn es 5 200 Euro wären?
    **Antwort:** Nein, bis einschließlich 5 000 Euro Streitwert besteht vor dem Bezirksgericht keine
    absolute Anwaltspflicht (§ 27 Abs 1 ZPO). Bei 5 200 Euro schon. Ob eine relative Anwaltspflicht nach
    § 29 ZPO besteht, ist nicht modelliert. -/
theorem anwalt_4800_oder_5200 :
    absoluteAnwaltspflicht .bezirksgericht { streitwert := 480000 } = false ∧
    absoluteAnwaltspflicht .bezirksgericht { streitwert := 520000 } = true := by
  decide

/-! ## Mahnverfahren und Fristen -/

open ZPO.Verfahrensgang in
/-- **Frage:** Ein Kunde schuldet mir 80 000 Euro. Kann ich ihn im Mahnverfahren klagen und bekomme ich
    dann ohne Verhandlung einen Zahlungsbefehl?
    **Antwort:** Nein, das Mahnverfahren gilt nur für Klagen, mit denen ausschließlich die Zahlung eines
    Geldbetrags von höchstens 75 000 Euro begehrt wird (§ 244 Abs 1 ZPO). Bei 75 000 Euro ginge es noch,
    sofern die Klage nicht unschlüssig ist und der Kunde seinen Wohnsitz im Inland hat (§ 244 Abs 2 ZPO). -/
theorem mahnklage_80000 :
    mahnverfahren { betrag := 8000000 } = .keinZahlungsbefehl .ueberGrenze ∧
    mahnverfahren { betrag := 7500000 } = .zahlungsbefehl := by
  decide

open ZPO.Verfahrensgang in
/-- **Frage:** Mir wurde am 3. Mai ein Zahlungsbefehl zugestellt. Kann ich noch am 1. Juni Einspruch
    erheben?
    **Antwort:** Nein, die Einspruchsfrist beträgt vier Wochen ab Zustellung und kann nicht verlängert
    werden (§ 248 Abs 2 ZPO); sie endet im Modell am 31. Mai. Fällt der letzte Tag auf einen Samstag,
    Sonntag oder Feiertag, kann sich das ändern (im Modell nicht berücksichtigt). -/
theorem einspruch_3_mai_bis_1_juni :
    rechtzeitig 3 31 = true ∧ rechtzeitig 3 32 = false := by
  decide

/-! ## Was kostet der Prozess? -/

open GGG.Pauschalgebuehr in
/-- **Frage:** Ich klage 4 800 Euro ein. Ist die Pauschalgebühr höher als 400 Euro, und was kostet sie,
    wenn ich die Klage zurückziehe, bevor sie dem Gegner zugestellt wurde?
    **Antwort:** Ja, nach Tarifpost 1 GGG (Beträge ab 1. August 2026) fallen für 3 500 bis 7 000 Euro
    Streitwert 436 Euro an; bei Rückzug vor Zustellung ermäßigt sie sich auf ein Viertel, also 109 Euro
    (Anmerkung 3). -/
theorem gebuehr_4800 :
    pauschalgebuehr .streitig 480000 .normal = 43600 ∧
    pauschalgebuehr .streitig 480000 .rueckzugVorZustellung = 10900 := by
  decide

open ZPO.Verfahrenshilfe in
/-- **Frage:** Ich habe 1 000 Euro verfügbar; meine Familie und ich brauchen davon 900 Euro für eine
    einfache Lebensführung. Der Prozess würde 1 500 Euro kosten. Bekomme ich Verfahrenshilfe?
    **Antwort:** Ja, zum Teil: 100 Euro sind frei verfügbar, die übrigen 1 400 Euro sind „einstweilen“
    befreit (§ 63 Abs 1, § 64 Abs 1 Z 1 ZPO), vorausgesetzt, die Rechtsverfolgung erscheint nicht offenbar
    mutwillig oder aussichtslos; sonst Nein. Der Betrag für den notwendigen Unterhalt ist im Modell ein
    Parameter. Später kann Nachzahlung auferlegt werden (§ 71 ZPO). -/
theorem verfahrenshilfe_teilweise :
    bewilligung (.natuerlich 100000 90000) 150000 false = .teilweise 140000 ∧
    bewilligung (.natuerlich 100000 90000) 150000 true = .versagt .mutwilligOderAussichtslos := by
  decide

open JN.Zustaendigkeitspruefung ZPO.Prozesseinreden260 ZPO.Klage226 ZPO.Prozessfaehigkeit Grundlagen.Fristende AVG.Fristen in
/-- **Frage:** Ich habe beim falschen Gericht geklagt. Ist mein Anspruch dann verloren?
    **Antwort:** Nicht allein deshalb. Weist das Gericht die Klage zurück, ohne dass du vorher eine Überweisung beantragen konntest, kannst du
    das binnen vierzehn Tagen ab Zustellung nachholen; die Klage bleibt dann anhängig (§ 230a ZPO). Erhebt die Gegenseite den Einwand, beantrage
    gleich dort die Überweisung (§ 261 Abs 6 ZPO). Nur neu zu klagen kann dich eine Frist oder die Unterbrechung der Verjährung kosten. Ist die
    Verhandlung schon angesetzt, die Klagebeantwortung aufgetragen oder ein Zahlungsbefehl ergangen und könnte man die örtliche Zuständigkeit
    vereinbaren, wird das Gericht nur auf rechtzeitigen Einwand tätig (§ 43 JN). -/
theorem falsches_gericht :
    ueberweisungPflicht (argKalender .offen) (tagNr 2026 12 14) (tagNr 2026 12 28) true false .nein = .besteht ∧
    ueberweisungPflicht (argKalender .offen) (tagNr 2026 12 14) (tagNr 2026 12 29) true false .nein = .nichtGeregelt ∧
    gerichtsanhaengigkeitBleibt true = .besteht ∧
    ausspruch43 ⟨.prorogabel, .vorLadung, false, .nein, ⟨2026, 1, 1⟩, .sonst⟩ = .klageZurueckweisen ∧
    ausspruch43 ⟨.prorogabel, .beantwortungAufgetragen, false, .nein, ⟨2026, 1, 1⟩, .sonst⟩ = .nichtsMehr ∧
    ausspruch43 ⟨.prorogabel, .tagsatzungBestimmt, true, .nein, ⟨2026, 1, 1⟩, .sonst⟩ = .unzustaendigErklaeren ∧
    ueberweisungStattzugeben true .nein = .besteht ∧ streitanhaengigkeitBleibtErhalten true = .besteht := by
  decide

open JN.Zustaendigkeitsdauer in
/-- **Frage:** Während mein Prozess läuft, zieht die beklagte Person um. Ist dann ein anderes Gericht zuständig?
    **Antwort:** Nein. War das Gericht bei der Klage zuständig, bleibt es das, auch wenn sich die Umstände ändern, die die Zuständigkeit
    begründet haben (§ 29 JN). Anders wäre es etwa, wenn jemand Immunität erlangt. -/
theorem umzug_waehrend_des_prozesses :
    dauer ⟨2025, 3, 1⟩ .ja .nein .sonstigerUmstand = .bleibtZustaendig ∧
    dauer ⟨2025, 3, 1⟩ .ja .nein .immunitaet = .endet := by
  decide

open JN.Delegation in
/-- **Frage:** Alle meine Zeugen wohnen weit weg vom Gericht. Kann der Prozess zu einem Gericht in ihrer Nähe wechseln?
    **Antwort:** Vielleicht. Beantragen es beide Seiten spätestens zu Beginn der Verhandlung, muss das Gericht an ein gleichartiges Gericht
    übertragen (§ 31a JN). Ohne Einigung kann eine Partei beantragen, dass das Oberlandesgericht oder der OGH aus Zweckmäßigkeit delegiert
    (§ 31 JN). Das ist die Ausnahme: Widerspricht die Gegenseite, muss die Zweckmäßigkeit eindeutig für beide Seiten sprechen. -/
theorem zeugen_weit_weg :
    abs1 musterLage31a = .muss ∧ abs1 { musterLage31a with beideBeantragen := false } = .nicht ∧
    delegation31 musterAntrag31 = .zulaessig .oberlandesgericht ∧
    delegation31 { musterAntrag31 with widerspruch := true, zweckmaessigEindeutig := .nein } = .unzulaessig ∧
    delegation31 { musterAntrag31 with widerspruch := true, zweckmaessigEindeutig := .ja } = .zulaessig .oberlandesgericht := by
  decide

/-! ## Richterinnen und Richter -/

open JN.RichterAblehnung in
/-- **Frage:** Darf eine Richterin entscheiden, wenn sie mit meinem Gegner verwandt oder verschwägert ist?
    **Antwort:** Mit Geschwistern, Onkeln, Tanten, Cousinen und Cousins: nein. Verwandte in der Seitenlinie schließen bis zum vierten Grad aus,
    Verschwägerte dort nur im zweiten Grad (etwa die Schwägerin). In gerader Linie (Eltern, Kinder, Enkel) immer. Dasselbe gilt nach der
    Rechtsprechung, wenn das Verhältnis zum Anwalt der Gegenseite besteht (§ 20 Abs 1 Z 2 JN). -/
theorem richter_verwandt_mit_gegner :
    ausschluss stichtagHeute (.seitenlinieVerwandt 4) .partei true = .ausgeschlossen 2 ∧
    ausschluss stichtagHeute (.seitenlinieVerschwaegert 2) .parteienvertreter true = .ausgeschlossen 2 ∧
    ausschluss stichtagHeute (.seitenlinieVerwandt 6) .partei true = .keinAusschluss := by
  decide

open JN.RichterAblehnung in
/-- **Frage:** Ich glaube, der Richter ist gegen mich voreingenommen. Was kann ich tun, und bis wann?
    **Antwort:** Ihn ablehnen, schriftlich oder zu Protokoll beim selben Gericht, mit genauen Gründen (§ 22 Abs 1 JN). Sofort: Wer den
    Grund kennt und trotzdem weiterverhandelt oder Anträge stellt, verliert das Recht (§ 21 Abs 2 JN). Ob der Grund reicht, entscheidet
    das Gericht. Wird die Ablehnung zurückgewiesen, gibt es Rekurs; wird ihr stattgegeben, gibt es kein Rechtsmittel (§ 24 Abs 2 JN). -/
theorem richter_voreingenommen :
    ablehnbar .keinAusschluss .ja = .ja ∧
    ablehnungVerloren .befangenheit true true false = true ∧
    ablehnungVerloren .befangenheit true false false = false ∧
    rekurs (.zurueckgewiesen false) true = .ja ∧ rekurs .stattgegeben true = .nein := by
  decide

open JN.Besetzung in
/-- **Frage:** Ich klage beim Landesgericht 200 000 Euro ein. Entscheidet ein Richter allein oder ein Senat?
    **Antwort:** In der Regel ein Richter allein. Ein Senat entscheidet, wenn der Wert über 100 000 Euro liegt und eine Partei das verlangt:
    die klagende schon in der Klage, die beklagte in der Klagebeantwortung (§ 7a Abs 1 und 2 JN). Außerdem gibt es Sachen, für die ein anderes
    Gesetz den Senat vorschreibt; dort entscheidet er auch ohne Antrag (§ 7a Abs 4 JN). Ob Ihre Klage so eine Sache ist, ist hier nicht
    geprüft. -/
theorem einzelrichter_oder_senat :
    besetzungGerichtshof { beispielSache with antrag := none } nichtsSpaeter false = some .einzelrichter ∧
    besetzungGerichtshof beispielSache nichtsSpaeter false = some (.senat 3 0) := by
  decide

open GGG.Pauschalgebuehr ZPO.Kosten in
/-- **Frage:** Ich klage 5 000 Euro ein. Was kostet das bei Gericht, und bekomme ich es zurück, wenn ich gewinne?
    **Antwort:** Die Pauschalgebühr beträgt 436 Euro (Stand Dezember 2026). Sie zahlen sie, wenn Sie die Klage einbringen. Gewinnen
    Sie zur Gänze, muss die Gegenseite Ihnen in der Regel Ihre Kosten samt dieser Gebühr ersetzen; anders, wenn sie keinen Anlass zur
    Klage gegeben und sofort anerkannt hat (§ 45 ZPO). Ob Sie das Geld dann auch bekommen, hängt davon ab, ob bei ihr etwas zu holen
    ist. Anwaltskosten kommen dazu. -/
theorem ggg_frage_5000_zurueck (vk vb gb : Nat) :
    pauschalgebuehr .streitig 500000 .normal = 43600 ∧ netto vk vb 43600 gb 500000 500000 = vk + 43600 :=
  ⟨by decide, netto_voller_erfolg _ _ _ _ _ (by decide)⟩

open GGG.Gebuehrenfreiheit ZPO.Verfahrenshilfe in
/-- **Frage:** Ich kann mir die Gerichtsgebühr nicht leisten. Bis wann muss ich Verfahrenshilfe beantragen?
    **Antwort:** Am besten gleich mit der Klage oder bei Ihrem ersten Schritt im Verfahren. Dann gilt die Befreiung auch für alles
    davor. Stellen Sie den Antrag später, sind Sie erst ab diesem Tag befreit; was vorher angefallen ist, müssen Sie zahlen. Die
    Befreiung gibt es nur, wenn das Gericht sie bewilligt. Sie gilt nicht für alle Gebühren, etwa nicht für Grundbuchseintragungen
    und Auszüge (§ 8 Abs 2 GGG). Und sie ist nur vorläufig: Bis drei Jahre nach Ende des Verfahrens kann das Gericht eine Nachzahlung
    verlangen, wenn Sie das ohne Gefährdung Ihres Unterhalts können (§ 71 ZPO). -/
theorem ggg_frage_verfahrenshilfe_bis_wann :
    freiNachVerfahrenshilfe .bewilligt ⟨2026, 3, 10⟩ ⟨2026, 3, 1⟩ true .andere = .frei ∧
    freiNachVerfahrenshilfe .bewilligt ⟨2026, 3, 10⟩ ⟨2026, 3, 1⟩ false .andere = .nichtFrei ∧
    freiNachVerfahrenshilfe .abgewiesen ⟨2026, 3, 10⟩ ⟨2026, 3, 10⟩ true .andere = .nichtFrei ∧
    erstrecktSich .eintragungTP9litb = false ∧ erstrecktSich .auszugTP9litd = false ∧
    nachzahlungAuferlegbar false true = true ∧ nachzahlungAuferlegbar true true = false := by
  decide

open GGG.Streitgenossen in
/-- **Frage:** Drei Nachbarn klagen gemeinsam eine Firma auf zusammen 5 000 Euro. Ist die Gebühr höher?
    **Antwort:** Ja. Die Beträge werden zusammengezählt, und weil Sie zu dritt klagen, kommen 15 Prozent dazu: aus 436 werden 501,40
    Euro (Stand Dezember 2026). Jede der drei Personen haftet für den ganzen Betrag. -/
theorem ggg_frage_drei_klaeger :
    zuschlag 1 43600 ⟨3, 1, true⟩ false ⟨2026, 12, 24⟩ = .betrag 6540 ∧ 43600 + 6540 = 50140 ∧
    GGG.Zahlungspflicht.ungeteilteHandBetrag 3 50140 = some 50140 := by
  decide

/-! ## Scheidung, Grundbuch und Beglaubigung bei Gericht -/

open GGG.TarifAusserstreit in
/-- **Frage:** Was kostet bei Gericht eine einvernehmliche Scheidung?
    **Antwort:** Für beide zusammen 812 Euro: 406 Euro für den Antrag und 406 Euro für die Vereinbarung. Geht es darin auch um eine
    Liegenschaft, sind es 1 015 Euro, und die Gebühr für die Eintragung im Grundbuch kommt dazu (Stand Dezember 2026). Wer
    höchstens 6 430 Euro Vermögen und 19 293 Euro Einkünfte im Jahr hat, zahlt auf Antrag nichts. -/
theorem ggg_frage_einvernehmliche_scheidung :
    scheidung ⟨false, false⟩ true false ⟨2026, 12, 24⟩ = some 81200 ∧
    scheidung ⟨false, false⟩ true true ⟨2026, 12, 24⟩ = some 101500 ∧
    einkommensschwachFrei true 643000 1929300 ⟨2026, 12, 24⟩ = some true := by
  decide

open GGG.TarifGrundbuch in
/-- **Frage:** Was kostet ein Grundbuchsauszug?
    **Antwort:** Die Abfrage einer Einlage kostet 4,89 Euro, ein Anbieter kann einen Zuschlag verlangen; den Auszug bei Gericht
    bekommen Sie für 19 Euro (Stand Dezember 2026). Seit 1. Oktober 2026 ist die Abfrage kostenlos, wenn Sie über JustizOnline
    Ihre eigene Einlage abfragen. -/
theorem ggg_frage_grundbuchsauszug :
    abfrage .vollabfrage ⟨.uebermittlungsstelle, false⟩ 1 ⟨2026, 12, 24⟩ = some 489 ∧
    abfrage .auszugHauptbuch ⟨.uebermittlungsstelle, false⟩ 1 ⟨2026, 12, 24⟩ = some 1900 ∧
    abfrage .vollabfrage ⟨.justizOnline, true⟩ 1 ⟨2026, 12, 24⟩ = some 0 := by
  decide

open GGG.TarifBeglaubigung in
/-- **Frage:** Ich lasse bei Gericht meine Unterschrift auf einer Urkunde über 1 000 Euro beglaubigen. Was kostet das?
    **Antwort:** 43 Euro: 19 Euro nach dem Wert und 24 Euro Zusatzgebühr (Stand Dezember 2026). Beim Notar gelten andere
    Tarife. -/
theorem ggg_frage_beglaubigung :
    jeUnterschrift (some 100000) ⟨2026, 12, 24⟩ = some 1900 ∧
    unterschriften 1 false (some 100000) ⟨2026, 12, 24⟩ = some 4300 := by
  decide

end AustrianLawLean.Fragen.Zivilprozess
