import AustrianLawLean.ABGB.Gesellschaft
import AustrianLawLean.UGB.Personengesellschaften
import AustrianLawLean.VerG.Organe
import AustrianLawLean.AktG.Aktienbuch61
import AustrianLawLean.AktG.Zwangsstrafen258
import AustrianLawLean.AktG.Anfechtung195
import AustrianLawLean.AktG.Ersatzansprueche134
import AustrianLawLean.AktG.Kapitalerhoehung149
import AustrianLawLean.AktG.Kapitalherabsetzung175
import AustrianLawLean.AktG.Sonderpruefung130
import AustrianLawLean.AktG.VereinfachteHerabsetzung182
import AustrianLawLean.AktG.Einzahlung57
import AustrianLawLean.AktG.Grundzuege
import AustrianLawLean.AktG.AufsichtsratAufgaben
import AustrianLawLean.AktG.AufsichtsratWahl
import AustrianLawLean.AktG.VorstandPflichten
import AustrianLawLean.AktG.TeilnahmeVertretung
import AustrianLawLean.AktG.Aktionaersantraege
import AustrianLawLean.AktG.AblaufStimmrecht
import AustrianLawLean.AktG.Nachgruendung45
import AustrianLawLean.AktG.Stimmrecht
import AustrianLawLean.AktG.EuroUmstellung
import AustrianLawLean.AktG.Inhaberaktien
import AustrianLawLean.AktG.Fortsetzung215
import AustrianLawLean.AktG.UmwandlungGmbH239
import AustrianLawLean.AktG.VerschmelzungEintragung223
import AustrianLawLean.AktG.Verteilung212
import AustrianLawLean.AktG.Zweigniederlassung254
import AustrianLawLean.GenG.Genossenschaft
import AustrianLawLean.UGB.UebergangHandelsrechtsaenderung
import AustrianLawLean.AktG.Ueberpruefung225c
import AustrianLawLean.AktG.Glaeubiger226

/-!
# Fragen: Gesellschaften, Verein, AG, Genossenschaft

Beispielfragen an die Module von AP 25. Die Antworten gelten im Modell (siehe Dateikopf der
Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Gesellschaften

/-! ## Gesellschaft bürgerlichen Rechts -/

open ABGB.Gesellschaft in
/-- **Frage:** Zwei Freunde bauen gemeinsam Websites für Kunden und teilen die Einnahmen, haben aber nie
    etwas ausgemacht. Wird daraus automatisch eine Gesellschaft?
    **Antwort:** Nein, nicht von selbst. Nach § 1175 ABGB braucht es einen Vertrag, der auch stillschweigend
    geschlossen werden kann, aber nur mit der Absicht der Beteiligten, einen Gesellschaftsvertrag zu schließen
    (OGH RS0022210). Ohne Vertrag liegt im Modell keine Gesellschaft vor; mit Vertrag wäre es eine
    Gesellschaft bürgerlichen Rechts, die nicht rechtsfähig ist. -/
theorem frage_freunde_websites :
    einstufung { personen := 2, gemeinsamerZweck := true, bestimmteTaetigkeit := true } = .keineGesellschaft ∧
    einstufung { personen := 2, vertrag := true, gemeinsamerZweck := true, bestimmteTaetigkeit := true } = .gesbr ∧
    rechtsfaehig .gesbr = some false := by
  decide

/-! ## Kommanditgesellschaft -/

open UGB.Personengesellschaften in
/-- **Frage:** Ich bin Kommanditistin mit 50 000 Euro Haftsumme und habe 20 000 Euro eingezahlt. Hafte ich
    für Schulden der KG mit meinem Privatvermögen?
    **Antwort:** Ja, aber nur beschränkt. Nach der Eintragung haften Sie den Gläubigern unmittelbar bis zur
    Haftsumme, soweit die Einlage nicht geleistet ist (§ 171 UGB): hier mit 30 000 Euro, bei voller Einzahlung
    nicht mehr. Der Komplementär haftet dagegen unbeschränkt. Zahlt die KG Ihnen Einlage zurück, lebt die
    Haftung in dieser Höhe wieder auf. -/
theorem frage_kommanditistin :
    let mara : Gesellschafter := { art := .kommanditist, haftsumme := 5000000, eingezahlt := 2000000 }
    haftung mara .nachEintragung = .hoechstens 3000000 ∧
    haftung { mara with eingezahlt := 5000000 } .nachEintragung = .hoechstens 0 ∧
    haftung { mara with zurueckgezahlt := 500000 } .nachEintragung = .hoechstens 3500000 ∧
    haftung { art := .unbeschraenkt } .nachEintragung = .unbeschraenkt := by
  decide

/-! ## Verein -/

open VerG.Organe in
/-- **Frage:** Haftet der Obmann des Vereins mit seinem Privatvermögen für Schulden des Vereins?
    **Antwort:** Nein, grundsätzlich nicht. Für Verbindlichkeiten haftet der Verein mit seinem Vermögen;
    Organwalter haften persönlich nur, wenn sich das aus anderen Gesetzen (etwa eigenes Delikt) oder aus einer
    persönlichen Verpflichtung (etwa Bürgschaft) ergibt (§ 23 VerG 2002). Vor der Entstehung des Vereins
    haften die Handelnden dagegen persönlich (§ 2 Abs 4). -/
theorem frage_vereinsobmann :
    haftetPersoenlich .keiner = false ∧ haftetPersoenlich .persoenlicheVerpflichtung = true ∧
    handelndeHaften true = true := by
  decide

/-! ## Aktiengesellschaft -/

open AktG.Grundzuege in
/-- **Frage:** Wie viel Kapital braucht eine Aktiengesellschaft, und wie viel muss bei der Gründung eingezahlt
    sein?
    **Antwort:** Das Grundkapital beträgt mindestens 70 000 Euro (§ 7 AktG). Werden die Aktien zum geringsten
    Ausgabebetrag ausgegeben, muss bei der Gründung mindestens ein Viertel eingefordert sein, also
    17 500 Euro (§ 28a Abs 1). 69 999 Euro Grundkapital genügen nicht. -/
theorem frage_ag_kapital :
    grundkapitalOk 7000000 = true ∧ grundkapitalOk 6999900 = false ∧
    einforderungOk 7000000 1750000 = true ∧ einforderungOk 7000000 1749900 = false := by
  decide

open AktG.VorstandVertretung in
/-- **Frage:** Nur ein Vorstand hat Ihren Vertrag mit der AG unterschrieben. Gilt er?
    **Antwort:** Meist nein. Bei mehreren Vorstandsmitgliedern müssen ohne andere Regel alle gemeinsam unterschreiben (§ 71 Abs 2 AktG). Die Satzung (die Gründungsurkunde der AG) oder ein von ihr ermächtigter Aufsichtsrat kann aber Einzelvertretung erlauben. Auch eine Ermächtigung durch den Vorstand für Ihr Geschäft genügt. Im Firmenbuch sehen Sie, wie die AG vertreten wird. -/
theorem frage_vorstand_allein :
    wirksamVertreten71 ⟨2026, 12, 24⟩ .gesetzlich ⟨2, [.vorstandsmitglied], false⟩ = some .ausgeschlossen ∧
    wirksamVertreten71 ⟨2026, 12, 24⟩ (.satzung .einzeln) ⟨2, [.vorstandsmitglied], true⟩ = some .besteht ∧
    wirksamVertreten71 ⟨2026, 12, 24⟩ (.aufsichtsrat .einzeln true) ⟨2, [.vorstandsmitglied], true⟩ = some .besteht ∧
    wirksamMitErmaechtigung71 ⟨2026, 12, 24⟩ .gesetzlich ⟨2, [.vorstandsmitglied], false⟩ .ja = some .besteht := by
  decide

open AktG.AufsichtsratAufgaben in
/-- **Frage:** Der Aufsichtsrat hat dem Geschäft nicht zugestimmt. Ist Ihr Vertrag mit der AG trotzdem gültig?
    **Antwort:** Ja, in der Regel. Die Zustimmung nach § 95 Abs 5 AktG bindet nur den Vorstand im Inneren (§ 74 Abs 2 AktG). Wussten Sie, dass der Vorstand so nicht handeln durfte, oder drängte sich das geradezu auf, ist der Vertrag schwebend unwirksam: Die AG kann ihn noch genehmigen (OGH 6Ob35/19v). Hätten Sie es erst durch Nachfragen erfahren, ist die Rechtsprechung nicht einheitlich. -/
theorem frage_ohne_zustimmung :
    ohneZustimmungGegenDritte95 ⟨2026, 12, 24⟩ .nein .nein = some .bindet ∧
    ohneZustimmungGegenDritte95 ⟨2026, 12, 24⟩ .ja .nein = some .schwebendUnwirksam ∧
    ohneZustimmungGegenDritte95 ⟨2026, 12, 24⟩ .nein .ja = some .offen := by
  decide

open AktG.AufsichtsratWahl in
/-- **Frage:** Sie haben 35 % der Stimmen. Bekommen Sie jemanden in den Aufsichtsrat?
    **Antwort:** Meist nein, allein durch den Anteil nicht. Die letzte Stelle gehört Ihrer Person nur, wenn dieselbe Hauptversammlung mindestens drei Mitglieder wählt und sie in allen früheren Wahlen ein Drittel der Stimmen erhält, ohne gewählt zu werden (§ 87 Abs 4 AktG). Sie muss auch für diese letzte Stelle kandidieren. Sitzt schon ein so gewähltes Mitglied im Aufsichtsrat oder sieht die Satzung Verhältniswahl vor, gilt das nicht. -/
theorem frage_minderheit_aufsichtsrat :
    minderheitsvertreter87 ⟨2026, 12, 24⟩ false 3 false true [⟨35, 100, false⟩, ⟨35, 100, false⟩] = some .besteht ∧
    minderheitsvertreter87 ⟨2026, 12, 24⟩ false 3 true true [⟨35, 100, false⟩, ⟨35, 100, false⟩] = some .nichtGeregelt ∧
    minderheitsvertreter87 ⟨2026, 12, 24⟩ true 3 false true [⟨35, 100, false⟩, ⟨35, 100, false⟩] = some .nichtGeregelt ∧
    minderheitsvertreter87 ⟨2026, 12, 24⟩ false 3 false false [⟨35, 100, false⟩, ⟨35, 100, false⟩] = some .nichtGeregelt := by
  decide

open AktG.VorstandPflichten in
/-- **Frage:** Sie sind Vorstand einer AG. Dürfen Sie nebenbei ein Konkurrenzunternehmen führen?
    **Antwort:** Nein, nicht ohne Einwilligung des Aufsichtsrats (§ 79 Abs 1 AktG). Ohne sie dürfen Sie gar kein Unternehmen betreiben, auch keines in einer anderen Branche. Bei Verstoß kann die AG Schadenersatz verlangen oder stattdessen die für eigene Rechnung gemachten Geschäfte an sich ziehen (§ 79 Abs 2). Ihre Ansprüche verjähren drei Monate, nachdem die übrigen Vorstände und Aufsichtsräte davon wissen, spätestens nach fünf Jahren (§ 79 Abs 3). -/
theorem frage_vorstand_konkurrenz :
    verstoss79 ⟨2026, 12, 24⟩ ⟨2026, 1, 1⟩ .unternehmenBetreiben .nein .nein = some .besteht ∧
    verstoss79 ⟨2026, 12, 24⟩ ⟨2026, 1, 1⟩ .unternehmenBetreiben .nein .ja = some .ausgeschlossen ∧
    anspruch79 ⟨2026, 12, 24⟩ ⟨2026, 1, 1⟩ .besteht .unternehmenBetreiben .schadenersatz = some .besteht ∧
    anspruch79 ⟨2026, 12, 24⟩ ⟨2026, 1, 1⟩ .besteht .geschaefteEigeneRechnung .eintritt = some .besteht := by
  decide

open AktG.TeilnahmeVertretung in
/-- **Frage:** Sie haben Ihre Aktien eine Woche vor der Hauptversammlung verkauft. Dürfen Sie noch teilnehmen und abstimmen?
    **Antwort:** Bei einer börsennotierten Gesellschaft ja, wenn Sie die Aktien am Ende des zehnten Tages vor der Versammlung noch hatten (§ 111 Abs 1 AktG).
    Sie müssen das bei Inhaberaktien rechtzeitig mit einer Depotbestätigung nachweisen (Abs 2). Wer die Aktien erst danach gekauft hat, darf nicht. Ohne
    Börsennotierung zählt dagegen das Aktienbuch zu Beginn der Versammlung, wenn die Satzung nichts anderes bestimmt (§ 112). -/
theorem frage_aktienverkauf_vor_hauptversammlung :
    berechtigt111 fassung111 100 false false 1 (some 93) = some true ∧ berechtigt111 fassung111 100 false false 93 none = some false ∧
    stand112 fassung112 100 false = some (.beginnDesTages 100) := by
  decide

open AktG.AblaufStimmrecht in
/-- **Frage:** Der Vorstand beantwortet Ihre Frage in der Hauptversammlung nicht. Darf er das?
    **Antwort:** Ja, aber nur aus gesetzlich genannten Gründen (§ 118 AktG). Er muss antworten, soweit Sie die Auskunft zur Beurteilung eines Tagesordnungspunkts
    brauchen, auch zu verbundenen Unternehmen. Schweigen darf er, wenn die Antwort dem Unternehmen erheblich schaden könnte, strafbar wäre oder sieben Tage lang
    als Frage und Antwort im Netz stand. Den Grund muss er nennen. -/
theorem frage_auskunft_hauptversammlung :
    auskunft118 fassung118 .angelegenheitDerGesellschaft false .ja .nein .nein none false 100 = some .besteht ∧
    auskunft118 fassung118 .beziehungZuVerbundenemUnternehmen false .ja .nein .nein none false 100 = some .besteht ∧
    auskunft118 fassung118 .angelegenheitDerGesellschaft false .ja .ja .nein none false 100 = some .ausgeschlossen ∧
    auskunft118 fassung118 .angelegenheitDerGesellschaft false .nein .nein .nein none false 100 = some .ausgeschlossen ∧
    auskunft118 fassung118 .angelegenheitDerGesellschaft false .ja .nein .ja none false 100 = some .ausgeschlossen ∧
    auskunft118 fassung118 .angelegenheitDerGesellschaft false .ja .nein .nein (some 93) true 100 = some .ausgeschlossen ∧
    grundHinweis118 fassung118 true = some .besteht := by
  decide

open AktG.Aktionaersantraege in
open Grundlagen.Fristende (argKalender) in
open Grundlagen (Datum) in
/-- **Frage:** Sie wollen einen Punkt auf die Tagesordnung der Hauptversammlung bringen. Wie viele Aktien brauchen Sie, und bis wann?
    **Antwort:** Allein oder zusammen mit anderen mindestens fünf Prozent des Grundkapitals, die Sie seit mindestens drei Monaten halten; die Satzung kann weniger
    genügen lassen (§ 109 AktG). Ihr schriftliches Verlangen mit Vorschlag und Begründung muss bei einer ordentlichen Versammlung spätestens am 21. Tag davor
    zugehen, sonst spätestens am 19. Tag. -/
theorem frage_tagesordnungsantrag :
    antragsrecht109 50000 1000000 3 none = true ∧ antragsrecht109 49999 1000000 3 none = false ∧ antragsrecht109 50000 1000000 2 none = false ∧
    verlangenBeachtlich109 (argKalender .offen) fassung109 50000 1000000 3 none true true (Datum.toTag ⟨2027, 6, 3⟩) (Datum.toTag ⟨2027, 6, 24⟩) true = some .ja ∧
    verlangenBeachtlich109 (argKalender .offen) fassung109 50000 1000000 3 none true true (Datum.toTag ⟨2027, 6, 4⟩) (Datum.toTag ⟨2027, 6, 24⟩) true = some .nein ∧
    verlangenBeachtlich109 (argKalender .offen) fassung109 50000 1000000 3 none true true (Datum.toTag ⟨2027, 6, 5⟩) (Datum.toTag ⟨2027, 6, 24⟩) false = some .ja ∧
    verlangenBeachtlich109 (argKalender .offen) fassung109 50000 1000000 3 none true true (Datum.toTag ⟨2027, 6, 6⟩) (Datum.toTag ⟨2027, 6, 24⟩) false = some .nein := by
  decide

open AktG.Nachgruendung45 in
/-- **Frage:** Ihre junge AG will ein Grundstück von einem Gründer kaufen. Reicht der Beschluss des Vorstands?
    **Antwort:** Nein, nicht bei einem Preis ab einem Zehntel des Grundkapitals in den ersten zwei Jahren seit der Eintragung. Dann
    braucht der Vertrag die Zustimmung der Hauptversammlung und die Eintragung ins Firmenbuch, sonst ist auch die Erfüllung unwirksam.
    Vorher prüfen ihn der Aufsichtsrat, der einen Nachgründungsbericht schreibt, und Gründungsprüfer. Dasselbe gilt beim Kauf von
    Personen, die den Gründern gleichstehen, etwa nahen Angehörigen; ausgenommen sind Käufe, die Gegenstand des Unternehmens sind,
    und solche in der Zwangsvollstreckung (§§ 45, 46 AktG). -/
theorem frage_grundstueck_vom_gruender_ag45 :
    pflicht45 beispiel45 = some .besteht ∧ unwirksam45 .besteht false false = .besteht ∧
    pflicht45 { beispiel45 with verguetung := 699999 } = some .nichtGeregelt ∧
    pflicht45 { beispiel45 with gegenstandDesUnternehmens := .ja } = some .ausgeschlossen ∧
    pruefpunkte45 ⟨2026, 1, 1⟩ = some [.angaben, .wert] := by
  decide

open AktG.Aktienbuch61 in
/-- **Frage:** Sie haben Namensaktien, stehen aber nicht im Aktienbuch. Bekommen Sie trotzdem eine Dividende?
    **Antwort:** Nein, denn gegenüber der Gesellschaft gilt nur als Aktionärin oder Aktionär, wer im Aktienbuch steht. Steht dort noch
    die Person, von der Sie gekauft haben, gilt diese. Ist niemand eingetragen, verfällt die Dividende mit Ablauf des Geschäftsjahres,
    in dem die Gewinnverteilung beschlossen wurde. Melden Sie die Übertragung deshalb vor diesem Ablauf an und weisen Sie sie nach
    (§ 61 AktG). -/
theorem frage_dividende_ohne_aktienbuch_ag61 :
    giltAlsAktionaer61 ⟨2026, 1, 1⟩ true false = some .ausgeschlossen ∧
    dividendeVerfallen61 ⟨2026, 5, 1⟩ ⟨2026, 12, 31⟩ ⟨2026, 12, 31⟩ false = some false ∧
    dividendeVerfallen61 ⟨2026, 5, 1⟩ ⟨2026, 12, 31⟩ ⟨2027, 1, 1⟩ false = some true ∧
    umschreibung61 ⟨2026, 1, 1⟩ true true = some .besteht := by
  decide

open AktG.Aktienbuch61 in
/-- **Frage:** Die AG verweigert die Zustimmung zum Verkauf Ihrer Aktien. Was können Sie tun?
    **Antwort:** Ja, Sie können etwas tun: Verweigern darf die Gesellschaft nur aus wichtigem Grund, und Sie können beim Gericht die
    Gestattung der Übertragung beantragen. Dafür muss der eingeforderte Betrag eingezahlt sein, und die Übertragung darf weder die
    Gesellschaft noch die übrigen Aktionäre oder die Gläubiger schädigen. Die Gesellschaft kann das abwenden, wenn sie binnen eines
    Monats nach Rechtskraft mit eingeschriebenem Brief einen anderen Erwerber zu den gleichen Bedingungen nennt (§ 62 AktG). -/
theorem frage_zustimmung_verweigert_ag62 :
    verweigerungErlaubt62 ⟨2026, 1, 1⟩ true .nein = some .ausgeschlossen ∧
    entscheidung62 ⟨2026, 1, 1⟩ beispiel62 = some .gestatten ∧
    entscheidung62 ⟨2026, 1, 1⟩ { beispiel62 with eingeforderterBetragEingezahlt := false } = some .abweisen ∧
    ersatzerwerberSperrt62 AustrianLawLean.Grundlagen.Fristende.argKalender ⟨2026, 3, 2⟩
      { eingeschrieben := true, gleicheBedingungen := false, andererErwerberBezeichnet := true,
        abgesendet := ⟨2026, 3, 30⟩, zugegangen := some ⟨2026, 4, 2⟩ } = some .nein := by
  decide

open AktG.Einzahlung57 in
/-- **Frage:** Sie haben Ihre Einlage nicht gezahlt. Können Sie die Aktie verlieren?
    **Antwort:** Ja, aber nicht sofort. Die Gesellschaft muss Ihnen zuerst eine Nachfrist setzen und androhen, dass Sie sonst Aktie und
    Einzahlungen verlieren. Die Nachfrist wird dreimal veröffentlicht; ist die Übertragung an die Zustimmung der Gesellschaft
    gebunden, genügt eine Aufforderung an Sie mit mindestens einem Monat. Zahlen Sie auch dann nicht, wird der Verlust durch
    Veröffentlichung erklärt, und für den Ausfall der Gesellschaft haften Sie bis zur Höhe des Rückstands und der später
    eingeforderten Beträge weiter (§§ 57, 58 AktG). -/
theorem frage_einlage_nicht_gezahlt_ag58 :
    nachfristGenuegt58 AustrianLawLean.Grundlagen.Fristende.argKalender beispielNachfrist58 = some .ja ∧
    verlustig58 ⟨2026, 6, 2⟩ true .ja true true = some .besteht ∧
    verlustig58 ⟨2026, 6, 2⟩ false .ja true true = some .ausgeschlossen ∧
    verlustig58 ⟨2026, 6, 2⟩ true .ja true false = some .ausgeschlossen ∧
    ausfallHaftung58 ⟨2026, 6, 2⟩ true 100 0 150 = some 100 := by
  decide +kernel

open AktG.Stimmrecht in
/-- **Frage:** Sie haben Vorzugsaktien ohne Stimmrecht. Können Sie trotzdem einmal mitstimmen?
    **Antwort:** Ja, wenn Ihr Vorzug ausfällt. Ein Jahr Ausfall genügt noch nicht: Erst wenn auch im nächsten Jahr der Rückstand nicht zusätzlich
    zum vollen Vorzug dieses Jahres nachgezahlt wird, haben Sie das Stimmrecht (§ 12a Abs 2 AktG). Es bleibt, bis alle Rückstände bezahlt sind, auch später entstandene.
    Zahlt die Gesellschaft im Folgejahr alles nach, bekommen Sie keines. -/
theorem frage_vorzugsaktien_stimmrecht :
    vorzugsStimmrecht12a ⟨2026, 12, 24⟩ [(100, 0), (100, 100)] = some [⟨100, .nein⟩, ⟨100, .ja⟩] ∧
    vorzugsStimmrecht12a ⟨2026, 12, 24⟩ [(100, 0), (100, 200)] = some [⟨100, .nein⟩, ⟨0, .nein⟩] ∧
    vorzugsStimmrecht12a ⟨2026, 12, 24⟩ [(100, 0), (100, 150), (100, 100)] = some [⟨100, .nein⟩, ⟨50, .ja⟩, ⟨50, .ja⟩] := by
  decide

open AktG.Inhaberaktien in
/-- **Frage:** Darf unsere nicht börsennotierte AG Inhaberaktien ausgeben?
    **Antwort:** Nur in zwei Fällen: wenn ihre Aktien mit ihrem Wissen über ein multilaterales Handelssystem (eine Handelsplattform) gehandelt werden
    oder die Satzung eine Börsennotierung oder einen solchen Handel als Absicht vorsieht (§ 10 Abs 1 AktG). Sonst müssen die Aktien auf Namen
    lauten (§ 9 Abs 1). Inhaberaktien dürfen außerdem erst nach voller Einzahlung ausgegeben werden. Und bis die Aktien tatsächlich an einer Börse
    oder Handelsplattform zugelassen sind, gelten auch für diese Inhaberaktien die Regeln für Namensaktien (§ 10 Abs 3); eine Absicht in der Satzung
    allein gibt also vorerst keine gewöhnlichen Inhaberaktien. -/
theorem frage_inhaberaktien_nicht_boersennotiert :
    inhaberaktieZulaessig10 ⟨2026, 12, 24⟩ .nein false false false = some .nein ∧
    inhaberaktieZulaessig10 ⟨2026, 12, 24⟩ .nein false false true = some .ja ∧
    inhaberaktieZulaessig10 ⟨2026, 12, 24⟩ .nein true true false = some .ja ∧
    ausgabeInhaberaktie10 ⟨2026, 12, 24⟩ .ja false = some .ausgeschlossen ∧
    namensregelnAufInhaberaktien10 ⟨2026, 12, 24⟩ none none = some .besteht := by
  decide

open AktG.Inhaberaktien in
/-- **Frage:** Sie haben alte Inhaberaktien auf Papier. Was sind sie noch wert?
    **Antwort:** Durfte Ihre Gesellschaft keine Inhaberaktien mehr haben (etwa weil sie weder an der Börse ist noch eine Notierung beabsichtigt), gilt
    Ihre Aktie seit 2014 als Namensaktie: Die Beteiligung ist also nicht weg. Die Papierurkunde selbst gilt dann seit 1. Oktober 2014 als kraftlos.
    Verlangen Sie von der Gesellschaft eine Namensaktie im Austausch (§ 262 Abs 28 und 33 AktG). -/
theorem frage_alte_inhaberaktien :
    giltAlsNamensaktie262 ⟨2026, 12, 24⟩ false true .nein = some .besteht ∧
    urkundeKraftlos262 ⟨2026, 12, 24⟩ .ja = some .besteht ∧
    umtauschAnspruch262 ⟨2026, 12, 24⟩ true false true .nein = some .besteht := by
  decide +kernel

open AktG.Inhaberaktien in
/-- **Frage:** Genügt eine zehn Tage alte Depotbestätigung, um zu zeigen, dass Sie jetzt Aktionär sind?
    **Antwort:** Nein. Soll die heutige Aktionärseigenschaft bewiesen werden, darf die Bestätigung bei der Vorlage höchstens sieben Tage alt sein
    (§ 10a Abs 2 AktG). Die Satzung darf die Frist nur verkürzen, nicht verlängern. Für die Teilnahme an der Hauptversammlung einer
    börsennotierten Gesellschaft gilt ein eigener Stichtag (§ 111), der hier nicht gerechnet ist. -/
theorem frage_alte_depotbestaetigung :
    alterDerDepotbestaetigung10a ⟨2026, 12, 24⟩ ⟨2026, 12, 14⟩ ⟨2026, 12, 24⟩ true none false = some .ausgeschlossen ∧
    alterDerDepotbestaetigung10a ⟨2026, 12, 24⟩ ⟨2026, 12, 14⟩ ⟨2026, 12, 24⟩ true (some 30) true = some .ausgeschlossen ∧
    alterDerDepotbestaetigung10a ⟨2026, 12, 24⟩ ⟨2026, 12, 17⟩ ⟨2026, 12, 24⟩ true none false = some .nichtGeregelt := by
  decide +kernel

open AktG.Ueberpruefung225c in
open AVG.Fristen (tagNr) in
open Grundlagen.Fristende (argKalender) in
open ZPO.UebergangRegel (kt) in
/-- **Frage:** Ihre AG wurde verschmolzen und Sie haben zu wenige neue Aktien bekommen. Können Sie das überprüfen lassen?
    **Antwort:** Ja, wenn Sie seit dem Beschluss durchgehend Aktionär waren und nicht verzichtet haben (§ 225c Abs 3 AktG). Stellen Sie den
    Antrag beim Gericht binnen eines Monats ab der Bekanntmachung der Eintragung (§ 225e Abs 2). Ist das Umtauschverhältnis nicht angemessen,
    bekommen Sie einen Ausgleich in Geld (§ 225c Abs 1); die Gesellschaft kann beim Gericht beantragen, stattdessen Aktien zu geben
    (§ 225e Abs 3). Eine Mindestbeteiligung brauchen Sie seit November 2011 nicht mehr. -/
theorem frage_verschmelzung_zu_wenig_aktien :
    antragsberechtigt225c ⟨2026, 12, 24⟩ false .ja false ⟨1, 100000000, false⟩ = some .besteht ∧
    antragsberechtigt225c ⟨2026, 12, 24⟩ false .ja true ⟨1, 100000000, false⟩ = some .ausgeschlossen ∧
    antragsberechtigt225c ⟨2026, 12, 24⟩ false .nein false ⟨1, 100000000, false⟩ = some .ausgeschlossen ∧
    antragRechtzeitig225e (argKalender .offen) (kt 2026 3 10) none none .ja (tagNr 2026 4 10) (tagNr 2026 4 10) true = some .ja ∧
    antragRechtzeitig225e (argKalender .offen) (kt 2026 3 10) none none .ja (tagNr 2026 4 11) (tagNr 2026 4 11) true = some .nein ∧
    anspruch225c ⟨2026, 12, 24⟩ .ja false = some .besteht ∧
    ermaechtigungsantrag225e ⟨2026, 12, 24⟩ true = some .besteht := by
  decide +kernel

open AktG.Glaeubiger226 in
open Grundlagen.Fristende (argKalender) in
open ZPO.UebergangRegel (kt) in
/-- **Frage:** Die AG, die Ihnen Geld schuldet, wird mit einer anderen verschmolzen. Bekommen Sie eine Sicherheit?
    **Antwort:** Nein, nicht von selbst. Sie müssen sich binnen sechs Monaten ab der Eintragung melden (§ 226 Abs 1 AktG). Außerdem müssen
    Sie glaubhaft machen, dass die Verschmelzung die Zahlung Ihrer Forderung gefährdet. Soweit Sie schon Zahlung verlangen können, bekommen
    Sie keine Sicherheit. -/
theorem frage_verschmelzung_sicherheit :
    sicherheit226 (argKalender .offen) (kt 2026 6 8) none (kt 2026 9 1) false .ja .nein = some .besteht ∧
    sicherheit226 (argKalender .offen) (kt 2026 6 8) none (kt 2026 9 1) false .nein .nein = some .ausgeschlossen ∧
    sicherheit226 (argKalender .offen) (kt 2026 6 8) none (kt 2027 1 4) false .ja .nein = some .ausgeschlossen ∧
    sicherheit226 (argKalender .offen) (kt 2026 6 8) none (kt 2026 9 1) false .ja .ja = some .ausgeschlossen := by
  decide

open AktG.Verteilung212 ZPO.UebergangRegel Grundlagen.Fristende in
/-- **Frage:** Ihre AG wird aufgelöst. Wann bekommen Sie als Aktionär Geld?
    **Antwort:** Das Vermögen darf in der Regel frühestens ein Jahr nach dem dritten Aufruf an die Gläubiger verteilt werden (§ 213 AktG). Bei strittigen oder noch nicht fälligen Schulden muss vorher
    Sicherheit geleistet werden. Was übrig bleibt, wird in der Regel nach den Anteilen am Grundkapital aufgeteilt (§ 212 AktG). Kam der dritte Aufruf am 15. Jänner 2026, darf frühestens am 16. Jänner
    2027 verteilt werden. -/
theorem frage_ag_aufloesung_geld :
    verteilungZulaessig213 argKalender (some (kt 2026 1 15)) (kt 2027 1 15) .nein .nein false = some .ausgeschlossen ∧
    verteilungZulaessig213 argKalender (some (kt 2026 1 15)) (kt 2027 1 16) .nein .nein false = some .nichtGeregelt ∧
    verteilungZulaessig213 argKalender (some (kt 2026 1 15)) (kt 2027 1 16) .nein .ja false = some .ausgeschlossen ∧
    verteilung212 ⟨2027, 1, 16⟩ false 900 [⟨100, 100, 0⟩, ⟨200, 200, 0⟩] = some (.verteilt ⟨[300, 600], [0, 0], 0⟩) := by
  decide +kernel

open AktG.VerschmelzungEintragung223 ZPO.UebergangRegel in
/-- **Frage:** Ihre AG wird mit einer anderen verschmolzen. Was wird aus Ihren Aktien?
    **Antwort:** Mit der Eintragung werden Sie in der Regel Aktionär der übernehmenden Gesellschaft (§ 225a Abs 3 AktG). Das Umtauschverhältnis steht im Verschmelzungsvertrag. Halten Sie es für zu
    niedrig, können Sie den Beschluss deshalb nicht anfechten (§ 225b AktG). Sie können aber bei Gericht eine Überprüfung mit barer Zuzahlung beantragen, wenn Sie seit dem Beschluss Aktionär sind (§ 225c
    AktG). Dafür haben Sie nur einen Monat, ab dem Tag, an dem die Eintragung als bekanntgemacht gilt (§ 225e Abs 2 AktG). -/
theorem frage_ag_verschmelzung_aktien :
    wirdAktionaer225a ⟨2026, 12, 25⟩ true false = some .besteht ∧
    anfechtungsgrund225b ⟨2026, 12, 25⟩ .umtauschverhaeltnisUnangemessen = some .ausgeschlossen := by
  decide

open AktG.Fortsetzung215 in
/-- **Frage:** Die Hauptversammlung hat die Auflösung beschlossen. Kann sie es sich anders überlegen?
    **Antwort:** Ja, solange mit der Verteilung des Vermögens nicht begonnen wurde (§ 215 Abs 1 AktG). Nötig sind drei Viertel des vertretenen Grundkapitals. Die Satzung darf mehr verlangen. Wirksam wird
    die Fortsetzung erst mit der Eintragung ins Firmenbuch. -/
theorem frage_ag_fortsetzung :
    fortsetzbar215 ⟨2026, 12, 25⟩ .hauptversammlung false false = some .besteht ∧
    fortsetzbar215 ⟨2026, 12, 25⟩ .hauptversammlung true false = some .ausgeschlossen ∧
    fortsetzungsBeschluss215 ⟨2026, 12, 25⟩ 75 100 none .ja .ja = some .nichtGeregelt ∧
    fortsetzungsBeschluss215 ⟨2026, 12, 25⟩ 74 100 none .ja .ja = some .ausgeschlossen ∧
    fortsetzungsBeschluss215 ⟨2026, 12, 25⟩ 79 100 (some ⟨4, 5⟩) .ja .ja = some .ausgeschlossen ∧
    wirkung215 ⟨2026, 12, 25⟩ none = some .ausgeschlossen := by
  decide

open AktG.Anfechtung195 in
/-- **Frage:** Sie waren nicht bei der Hauptversammlung Ihrer AG. Können Sie einen Beschluss allein deshalb anfechten, weil er Ihnen
    nicht passt?
    **Antwort:** Nein, der Beschluss muss gegen Gesetz oder Satzung verstoßen. Außerdem dürfen Sie ohne Teilnahme nur in wenigen
    Fällen klagen, etwa wenn Sie zu Unrecht nicht zugelassen wurden oder die Versammlung fehlerhaft einberufen war. Die Klage gegen
    die Gesellschaft muss binnen eines Monats ab dem Beschluss bei Gericht einlangen (§§ 196, 197 AktG). -/
theorem frage_nicht_teilgenommen_anfechten_ag196 :
    anfechtungsgrund195 ⟨2026, 1, 2⟩ (.inhalt .nein) = some .nein ∧
    befugt196 ⟨2026, 1, 2⟩ (.aktionaer false false false true false false false) false = some .nein ∧
    befugt196 ⟨2026, 1, 2⟩ (.aktionaer false false false true true false false) false = some .ja ∧
    klageRechtzeitig197 Grundlagen.Fristende.kalender2026 ⟨2026, 3, 4⟩ ⟨2026, 4, 3⟩ = some .ja ∧
    klageRechtzeitig197 Grundlagen.Fristende.kalender2026 ⟨2026, 3, 4⟩ ⟨2026, 4, 8⟩ = some .nein := by
  decide

open AktG.Kapitalherabsetzung175 in
/-- **Frage:** Eine österreichische AG setzt ihr Grundkapital herab, und sie schuldet Ihnen Geld, das noch nicht fällig ist. Bekommen
    Sie Sicherheit?
    **Antwort:** Ja, meistens: Bei der ordentlichen Herabsetzung, wenn Ihre Forderung vor deren Eintragung entstanden ist und Sie sich
    binnen sechs Monaten danach melden. Sie müssen nicht zeigen, dass Ihr Geld gefährdet ist. Zahlungen an die Aktionäre darf es erst
    danach und nach Ihrer Sicherstellung geben. Bei der vereinfachten Herabsetzung, die Verluste ausgleicht, gibt es keine
    Sicherheit (§§ 178, 182 AktG). -/
theorem frage_sicherheit_bei_kapitalherabsetzung_ag178 :
    (sicherheit178 Grundlagen.Fristende.kalender2026 .art5 ⟨2026, 1, 9⟩ ⟨2026, 3, 5⟩ ⟨2026, 3, 9⟩ 500000 0 false).map (·.anspruch)
      = some .ja ∧
    zahlungWirksam178 ⟨2026, 3, 5⟩ ⟨2026, 9, 6⟩ false = some .nein ∧
    AktG.VereinfachteHerabsetzung182.giltSinngemaess182 ⟨2026, 1, 2⟩ .p178 = some false := by
  decide

open AktG.Kapitalerhoehung149 in
/-- **Frage:** Ihre AG gibt neue Aktien aus. Dürfen Sie welche kaufen, bevor andere zum Zug kommen?
    **Antwort:** Meistens ja: Sie dürfen neue Aktien im selben Anteil kaufen, den Sie jetzt halten. Dafür haben Sie mindestens zwei Wochen Zeit. Die
    Hauptversammlung (das Treffen der Aktionäre) kann dieses Recht ausschließen. Dafür braucht sie mehr Ja- als Nein-Stimmen und drei Viertel des
    dabei vertretenen Kapitals, außerdem eine Ankündigung und einen Bericht des Vorstands (§ 153 AktG). -/
theorem frage_bezugsrecht_ag153 :
    bezugsAnteil153 ⟨2026, 12, 24⟩ 100 1000000 250000 = some (25, 0) ∧
    bezugsfristGenuegt153 ⟨2027, 5, 3⟩ ⟨2027, 5, 17⟩ = some true ∧ bezugsfristGenuegt153 ⟨2027, 5, 3⟩ ⟨2027, 5, 16⟩ = some false ∧
    erhoehungBeschlossen149 ⟨2027, 1, 1⟩ .gesetzlich 10 20 80 100 = some (some .nein) ∧
    ausschlussZulaessig153 ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ ⟨true, true, true, true, false, false⟩ .gesetzlich 74 100 .ja = some .ausgeschlossen ∧
    ausschlussZulaessig153 ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ ⟨true, false, true, true, false, false⟩ .gesetzlich 80 100 .ja = some .ausgeschlossen ∧
    ausschlussZulaessig153 ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ ⟨true, true, false, true, false, false⟩ .gesetzlich 80 100 .ja = some .ausgeschlossen ∧
    ausschlussZulaessig153 ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ ⟨true, true, true, true, false, false⟩ .gesetzlich 75 100 .ja = some .nichtGeregelt := by
  decide +kernel

open AktG.Sonderpruefung130 in
/-- **Frage:** Sie vermuten, dass der Vorstand der AG geschadet hat. Können Sie als Kleinaktionär eine Prüfung verlangen?
    **Antwort:** Mit wenigen Aktien allein nicht: Lehnt die Hauptversammlung (das Treffen der Aktionäre) die Prüfung ab, braucht es beim Gericht
    Aktionäre mit zusammen zehn Prozent des Kapitals. Diese müssen ihre Aktien seit mindestens drei Monaten vor der Versammlung bis zur Entscheidung
    halten und Gründe für einen Verdacht auf Unredlichkeit oder grobe Verstöße haben. Geht es um die Geschäftsführung, darf der Vorgang höchstens
    zwei Jahre alt sein (§ 130 AktG). -/
theorem frage_sonderpruefung_ag130 :
    gerichtlicheBestellung130 ⟨2027, 6, 1⟩ ⟨2027, 6, 1⟩ true false ⟨2026, 6, 1⟩ ⟨2027, 6, 1⟩ ⟨2027, 6, 1⟩ 100 1000 ⟨2027, 3, 1⟩ .ja .ja =
      some .besteht ∧
    gerichtlicheBestellung130 ⟨2027, 6, 1⟩ ⟨2027, 6, 1⟩ true false ⟨2026, 6, 1⟩ ⟨2027, 6, 1⟩ ⟨2027, 6, 1⟩ 99 1000 ⟨2027, 3, 1⟩ .ja .ja =
      some .ausgeschlossen ∧
    gerichtlicheBestellung130 ⟨2027, 6, 1⟩ ⟨2027, 6, 1⟩ true false ⟨2026, 6, 1⟩ ⟨2027, 6, 1⟩ ⟨2027, 6, 1⟩ 100 1000 ⟨2027, 3, 2⟩ .ja .ja =
      some .ausgeschlossen ∧
    gerichtlicheBestellung130 ⟨2027, 6, 1⟩ ⟨2027, 6, 1⟩ true false ⟨2026, 6, 1⟩ ⟨2027, 6, 1⟩ ⟨2027, 6, 1⟩ 100 1000 ⟨2027, 3, 1⟩ .ja .nein =
      some .ausgeschlossen ∧
    gerichtlicheBestellung130 ⟨2027, 6, 1⟩ ⟨2027, 6, 1⟩ true false ⟨2025, 5, 31⟩ ⟨2027, 6, 1⟩ ⟨2027, 6, 1⟩ 100 1000 ⟨2027, 3, 1⟩ .ja .ja =
      some .ausgeschlossen := by
  decide +kernel

open AktG.Ersatzansprueche134 in
/-- **Frage:** Die Hauptversammlung will den Vorstand nicht klagen. Können Aktionäre das erzwingen?
    **Antwort:** Ja, aber nur Aktionäre mit zusammen zehn Prozent des Kapitals, in manchen Fällen mit fünf. Sie verlangen es in der
    Hauptversammlung (dem Treffen der Aktionäre) und müssen ihre Aktien seit drei Monaten davor bis zum Ende des Streits halten. Der Anspruch darf
    nicht offensichtlich unbegründet sein, und geklagt werden muss binnen sechs Monaten. Sie tragen die Kosten, die die Gesellschaft sonst selbst
    hätte, und müssen vielleicht Geld als Sicherheit hinterlegen. Klagen Sie grundlos und handeln dabei mit Absicht oder grob fahrlässig, müssen
    Sie den Schaden ersetzen (§§ 134, 135 AktG). -/
theorem frage_klage_gegen_vorstand_ag134 :
    mussGeltendMachen134 ⟨2027, 6, 1⟩ ⟨2027, 6, 1⟩ 0 100 ⟨.vorstand, true, true, 100, 1000, false, .nein, ⟨2027, 3, 1⟩, ⟨2027, 6, 1⟩, .ja⟩ =
      some .besteht ∧
    mussGeltendMachen134 ⟨2027, 6, 1⟩ ⟨2027, 6, 1⟩ 0 100 ⟨.vorstand, true, true, 50, 1000, true, .nein, ⟨2027, 3, 1⟩, ⟨2027, 6, 1⟩, .ja⟩ =
      some .besteht ∧
    mussGeltendMachen134 ⟨2027, 6, 1⟩ ⟨2027, 6, 1⟩ 0 100 ⟨.vorstand, true, true, 50, 1000, false, .nein, ⟨2027, 3, 1⟩, ⟨2027, 6, 1⟩, .ja⟩ =
      some .nichtGeregelt ∧
    mussGeltendMachen134 ⟨2027, 6, 1⟩ ⟨2027, 6, 1⟩ 0 100 ⟨.vorstand, true, true, 100, 1000, false, .nein, ⟨2027, 3, 2⟩, ⟨2027, 6, 1⟩, .ja⟩ =
      some .nichtGeregelt ∧
    mussGeltendMachen134 ⟨2027, 6, 1⟩ ⟨2027, 6, 1⟩ 0 100 ⟨.vorstand, true, true, 100, 1000, false, .ja, ⟨2027, 3, 1⟩, ⟨2027, 6, 1⟩, .ja⟩ =
      some .nichtGeregelt ∧
    geltendmachungRechtzeitig135 ⟨2027, 2, 1⟩ (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) ⟨2027, 2, 1⟩ ⟨2027, 8, 3⟩ = some .nein ∧
    kostenpflichtDerMinderheit135 ⟨2027, 6, 1⟩ .ja = some .besteht ∧
    sicherheitAnzuordnen135 ⟨2027, 6, 1⟩ .ja = some .besteht ∧
    haftungGegenueberBeklagtem135 ⟨2027, 6, 1⟩ .ja .nein .ja = some .besteht ∧
    haftungGegenueberBeklagtem135 ⟨2027, 6, 1⟩ .ja .nein .nein = some .nichtGeregelt := by
  decide +kernel

open UGB.UebergangSchillingKapital ZPO.UebergangRegel AktG.Inhaberaktien in
/-- **Frage:** Die Aktien Ihrer Firma lauten noch auf Schilling. Darf das so bleiben, und gilt Ihr altes Papier noch?
    **Antwort:** Ja, die Aktien dürfen auf Schilling bleiben, wenn die Aktiengesellschaft vor 1999 eingetragen oder angemeldet war, manchmal auch
    später. Ein altes Inhaberpapier kann trotzdem seit Oktober 2014 ungültig sein. Ihren Anteil verlieren Sie dadurch nicht: Er läuft als Aktie auf
    Ihren Namen weiter. Will die Firma ihr Kapital erhöhen oder senken, muss spätestens dann ihre Satzung, also ihr Regelwerk, an das neue Recht
    angepasst sein (Art. 10 §§ 3 und 4, § 262 Abs 28 und 33 AktG). -/
theorem frage_aktien_in_schilling_ag_a10 :
    fall (.ag true) (kt 1998 12 31) none = some .p3 ∧ schilling .p3 = .besteht ∧
    fall (.ag true) (kt 1999 1 1) (some (kt 2001 12 31)) = some .p4 ∧ schilling .p4 = .besteht ∧
    urkundeKraftlos262 ⟨2026, 12, 25⟩ .ja = some .besteht ∧
    giltAlsNamensaktie262 ⟨2026, 12, 25⟩ false true .nein = some .besteht ∧
    eintragung .p3 .kapitalbeschluss (kt 2026 12 25) .nein = .ausgeschlossen := by
  decide +kernel

open AktG.Zwangsstrafen258 in
/-- **Frage:** Der Vorstand Ihrer AG legt dem Aufsichtsrat den Jahresabschluss nicht vor. Kann das Gericht ihn dazu zwingen?
    **Antwort:** Ja. Das Firmenbuchgericht hält die Vorstandsmitglieder mit Geldstrafen dazu an (§ 258 AktG). Jede Strafe beträgt höchstens
    3 600 Euro, ab der dritten bei größeren Gesellschaften mehr. Es braucht aber ein Verschulden, wobei leichte Fahrlässigkeit genügt. Wer die
    Pflicht gar nicht erfüllen kann, wird nicht bestraft. -/
theorem frage_zwangsstrafe_vorstand :
    anzuhalten258 ⟨2026, 3, 1⟩ false .vorstandsmitglied .p96Abs1 = some .besteht ∧
    betrag258 ⟨2026, 3, 1⟩ false .vorstandsmitglied .p96Abs1 .ja .ja .klein 1 360000 = some .besteht ∧
    betrag258 ⟨2026, 3, 1⟩ false .vorstandsmitglied .p96Abs1 .ja .ja .klein 1 360001 = some .ausgeschlossen ∧
    betrag258 ⟨2026, 3, 1⟩ false .vorstandsmitglied .p96Abs1 .ja .ja .gross 3 2160000 = some .besteht ∧
    betrag258 ⟨2026, 3, 1⟩ false .vorstandsmitglied .p96Abs1 .ja .ja .gross 2 360001 = some .ausgeschlossen ∧
    betrag258 ⟨2026, 3, 1⟩ false .vorstandsmitglied .p96Abs1 .nein .ja .klein 1 100 = some .ausgeschlossen ∧
    betrag258 ⟨2026, 3, 1⟩ false .vorstandsmitglied .p96Abs1 .ja .nein .klein 1 100 = some .ausgeschlossen := by
  decide

open AktG.UmwandlungGmbH239 (anspruch244) in
open AktG.VerschmelzungGmbH234a (annahmefrist234b) in
open Grundlagen.Fristende (argKalender) in
open AVG.Fristen (tagNr) in
/-- **Frage:** Ihre AG wird in eine GmbH umgewandelt und Sie wollen nicht mitmachen. Bekommen Sie Geld für Ihre Anteile?
    **Antwort:** Ja, wenn Sie in der Hauptversammlung Widerspruch zu Protokoll gegeben haben. Sie dürfen Ihre Anteile bis zu Ihrer Forderung nicht weggeben. Dann können Sie diese gegen eine angemessene Barabfindung hergeben. Für die Annahme haben Sie zwei Monate ab dem Tag, an dem die Eintragung als bekannt gemacht gilt. -/
theorem frage_umwandlung_barabfindung :
    anspruch244 ⟨2026, 1, 1⟩ true true .keiner = some .besteht ∧ anspruch244 ⟨2026, 1, 1⟩ false true .keiner = some .ausgeschlossen ∧
    anspruch244 ⟨2026, 1, 1⟩ true false .keiner = some .ausgeschlossen ∧
    annahmefrist234b (argKalender .offen) ⟨2026, 6, 1⟩ ⟨2026, 8, 10⟩ none false none = some (.endet (.am (tagNr 2026 10 12))) := by
  decide +kernel

open AktG.Zweigniederlassung254 (bestellpflicht254 beschraenkung254) in
/-- **Frage:** Eine Aktiengesellschaft aus den USA eröffnet eine Niederlassung in Österreich. Braucht sie hier einen Vertreter?
    **Antwort:** Ja, sie muss mindestens eine Person mit gewöhnlichem Aufenthalt in Österreich als ständigen Vertreter bestellen. Er vertritt die Gesellschaft für alle Geschäfte der Niederlassung. Eine Beschränkung seiner Vollmacht wirkt nicht gegenüber Dritten. Firmen aus der EU oder dem EWR dürfen das, müssen es aber nicht. -/
theorem frage_zweigniederlassung_vertreter :
    bestellpflicht254 ⟨2026, 1, 1⟩ .drittstaat ⟨.einzel, 0, 0, true, true⟩ = some .besteht ∧
    bestellpflicht254 ⟨2026, 1, 1⟩ .drittstaat ⟨.einzel, 1, 1, true, false⟩ = some .besteht ∧
    beschraenkung254 ⟨2026, 1, 1⟩ .drittstaat .umfang = some .ausgeschlossen ∧
    bestellpflicht254 ⟨2026, 1, 1⟩ .euEwr ⟨.einzel, 0, 0, true, true⟩ = some .nichtGeregelt := by
  decide

/-! ## Genossenschaft -/

open GenG.Genossenschaft in
/-- **Frage:** Ich bin Mitglied einer Genossenschaft mit drei Geschäftsanteilen zu je 100 Euro. Hafte ich den
    Gläubigern der Genossenschaft, und wie viele Stimmen habe ich?
    **Antwort:** Nein, den Gläubigern gegenüber nicht direkt (§ 2 GenG); nur im Konkurs oder in der Liquidation
    müssen Sie ausstehende Einlagen einzahlen und Nachschüsse leisten, soweit es zur Befriedigung der
    Gläubiger nötig ist. Die Nachschüsse betragen mangels anderer Regelung im Genossenschaftsvertrag je
    Geschäftsanteil einen weiteren Betrag in dessen Höhe, hier höchstens 300 Euro (§ 76). Stimmen haben Sie eine, unabhängig
    von der Zahl der Anteile (§ 27 Abs 2). -/
theorem frage_genossenschaft :
    zahlungspflicht false 100000 0 3 10000 .standard = 0 ∧
    zahlungspflicht true 100000 0 3 10000 .standard = 30000 ∧
    stimmen 3 none = 1 := by
  decide

open GenG.Genossenschaft in
/-- **Frage:** Muss unsere Genossenschaft mit 45 dauernd beschäftigten Arbeitnehmern jedes Jahr revidiert
    werden?
    **Antwort:** Ja. Ab dauernd 40 Arbeitnehmern braucht sie einen Aufsichtsrat (§ 24 Abs 1 GenG) und muss
    dann nach § 1 Abs 1 GenRevG in jedem Geschäftsjahr revidiert werden; mit 12 Arbeitnehmern genügt, wenn
    keine zwei Größenmerkmale des § 221 UGB überschritten sind, jedes zweite Jahr. -/
theorem frage_revision :
    revisionsabstand 45 false = 1 ∧ revisionsabstand 12 false = 2 := by
  decide

/-! ## Dürfen wir „OHG“ im Namen behalten? -/

open UGB.UebergangHandelsrechtsaenderung in
/-- **Frage:** Unsere offene Handelsgesellschaft mit Sitz in Österreich führte am 1. Jänner 2007 „OHG“ in der Firma. Dürfen wir „OHG“ im Namen behalten?
    **Antwort:** Ja, Sie dürfen „OHG“ weiterführen. Die Gesellschaft gilt seit 2007 als offene Gesellschaft. Haftet in ihr keine natürliche Person unbeschränkt, muss die Firma darauf zusätzlich hinweisen (§ 19 Abs 2 UGB; OGH 6Ob132/07s). Für Gesellschaften, die den Zusatz damals nicht führten, sagt diese Regel nichts. -/
theorem frage_ohg_behalten :
    darfOhgBeibehalten .ja .ja = .ja ∧ alsNeueRechtsform .ohg ⟨2005, 1, 1⟩ = some .og ∧
    rechtsformzusatzPflicht ⟨2005, 1, 1⟩ .ja .ja .ja ⟨2026, 1, 1⟩ = .nein := by
  decide +kernel

end AustrianLawLean.Fragen.Gesellschaften
