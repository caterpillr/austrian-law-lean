import AustrianLawLean.GewO.Gewerbe
import AustrianLawLean.GewO.Anmeldung339
import AustrianLawLean.GewO.Anzeigen345
import AustrianLawLean.GewO.Kontrolle338
import AustrianLawLean.GewO.Nachbarn356
import AustrianLawLean.GewO.Pruefung350
import AustrianLawLean.GewO.Baumeister99
import AustrianLawLean.GewO.Entziehung87
import AustrianLawLean.GewO.Erloeschen80
import AustrianLawLean.GewO.Nichtausuebung90a
import AustrianLawLean.GewO.RuhenUndVersicherung93
import AustrianLawLean.GewO.Voraussetzungen8
import AustrianLawLean.GewO.Fortbetrieb41
import AustrianLawLean.GewO.Gastgarten76a
import AustrianLawLean.GewO.Genehmigungspflicht74
import AustrianLawLean.GewO.Nachtraeglich79
import AustrianLawLean.GewO.Nebenrechte32
import AustrianLawLean.UStG.Kleinunternehmer
import AustrianLawLean.UGB.Rechnungslegung
import AustrianLawLean.UGB.Maengelruege
import AustrianLawLean.EStG.Gewinnermittlung
import AustrianLawLean.EStG.GewinnRueckstellungen
import AustrianLawLean.GewO.Adressverlag151
import AustrianLawLean.GewO.Handwerksrechte150
import AustrianLawLean.GewO.Markt286
import AustrianLawLean.GewO.Personenbetreuung159
import AustrianLawLean.GewO.AusserHaus50
import AustrianLawLean.GewO.Feilbieten53
import AustrianLawLean.GewO.Bestellungen54
import AustrianLawLean.GewO.Gastgewerbe111
import AustrianLawLean.GewO.Sperrstunde113
import AustrianLawLean.GewO.Rauchfangkehrer120
import AustrianLawLean.GewO.Beratung118
import AustrianLawLean.KSchG.Ruecktritt
import AustrianLawLean.FAGG.Verbraucherkauf
import AustrianLawLean.GewO.Arbeitskraefte135
import AustrianLawLean.GewO.Aussenaggregat358a
import AustrianLawLean.GewO.GisaAuskunft365c
import AustrianLawLean.GewO.Handwerk131
import AustrianLawLean.GewO.Sorgfalt365o
import AustrianLawLean.GewO.Vereinfacht359b
import AustrianLawLean.GewO.VersicherungsvermittlerPflichten137b
import AustrianLawLean.GewO.Altanlagen376
import AustrianLawLean.GewO.Altberechtigungen376
import AustrianLawLean.GewO.BeratungStattStrafe371b
import AustrianLawLean.GewO.Dienstleistung373a
import AustrianLawLean.GewO.GefaehrlicheStoffeAnlage5
import AustrianLawLean.GewO.Meisterpruefung20
import AustrianLawLean.GewO.Neuregelungen376
import AustrianLawLean.GewO.Strafen366
import AustrianLawLean.GewO.UnfallPflichten84d
import AustrianLawLean.GewO.Unfallbetrieb84b
import AustrianLawLean.GewO.Verantwortung370
import AustrianLawLean.GewO.Verdachtsmeldung365t
import AustrianLawLean.GewO.Versicherungsvermittlung137
import AustrianLawLean.GewO.Zwangsmassnahmen360

/-!
# Fragen: Unternehmer, Gewerbe und Kleinunternehmer

Beispielfragen an die Module von AP 21. Die Antworten gelten im Modell (siehe Dateikopf der
Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Gewerbe

/-! ## Gewerbe nebenbei -/

open GewO.Gewerbe in
/-- **Frage:** Ich bin angestellt und möchte nebenbei regelmäßig Websites für kleine Betriebe
    gestalten, um Geld zu verdienen. Brauche ich dafür einen Gewerbeschein?
    **Antwort:** Ja. Wer selbständig, regelmäßig und in der Absicht, einen Ertrag zu erzielen, tätig
    ist, übt nach § 1 Abs 2 GewO gewerbsmäßig eine Tätigkeit aus; dass daneben ein Dienstverhältnis
    besteht, spielt dafür keine Rolle. Das Gewerbe muss bei der Bezirksverwaltungsbehörde angemeldet
    werden (§ 339 GewO), erst dann darf es ausgeübt werden. Ist die Tätigkeit nicht in § 94 GewO
    ausdrücklich angeführt, ist es ein freies Gewerbe ohne Befähigungsnachweis (§ 5 Abs 2 GewO);
    ob das für Websites zutrifft, setzt das Modell voraus. -/
theorem frage_gewerbeschein_nebenbei :
    gewerbsmaessig { selbstaendig := true, regelmaessig := true, ertragsabsicht := true } = true ∧
    ausuebung .freiesGewerbe {} false false = .anmeldungFehlt ∧
    ausuebung .freiesGewerbe {} false true = .anmeldungBefaehigungUndKeinAusschluss := by
  decide

/-! ## Umsatzsteuer und Kleinunternehmer -/

open UStG.Kleinunternehmer in
/-- **Frage:** Ich habe im Vorjahr 30 000 Euro Umsatz gemacht und komme heuer auf 40 000 Euro. Muss ich
    Umsatzsteuer verrechnen?
    **Antwort:** Nein. Bei höchstens 55 000 Euro Umsatz im vorangegangenen Kalenderjahr und im
    laufenden Jahr bisher sind die Umsätze als Kleinunternehmer steuerfrei (§ 6 Abs 1 Z 27 UStG). Dafür
    haben Sie keinen Vorsteuerabzug; wollen Sie ihn, können Sie auf die Befreiung verzichten (§ 6
    Abs 3), sind dann aber fünf Kalenderjahre daran gebunden. -/
theorem frage_umsatzsteuer_40000 :
    lage true false 3000000 4000000 = .befreit ∧
    vorsteuerabzug (lage true false 3000000 4000000) = some false := by
  decide

open UStG.Kleinunternehmer in
/-- **Frage:** Ich war voriges Jahr mit 40 000 Euro Umsatz Kleinunternehmer und habe heuer schon 58 000
    Euro erreicht. Muss ich jetzt Umsatzsteuer verrechnen, und wie ist es im nächsten Jahr?
    **Antwort:** Nein, noch nicht in diesem Jahr: Wird die Kleinunternehmergrenze von 55 000 Euro um
    nicht mehr als 10 % überschritten (bis 60 500 Euro), gilt die Befreiung noch bis zum Ende des
    Kalenderjahres (§ 6 Abs 1 Z 27 UStG). Im nächsten Jahr sind Sie aber nicht mehr befreit, weil Ihr
    Umsatz im vorangegangenen Kalenderjahr über 55 000 Euro lag. Bei mehr als 60 500 Euro endet die
    Befreiung schon ab dem Zeitpunkt der Überschreitung. -/
theorem frage_ueberschreiten_grenze :
    lage true false 4000000 5800000 = .befreitBisJahresende ∧
    lage true false 5800000 0 = .steuerpflichtigWegenVorjahr ∧
    lage true false 4000000 6100000 = .steuerpflichtigAbUeberschreiten := by
  decide

/-! ## Bilanzieren -/

open UGB.Rechnungslegung EStG.Gewinnermittlung in
/-- **Frage:** Ich bin Einzelunternehmer und mache 500 000 Euro Umsatz im Jahr. Muss ich bilanzieren?
    **Antwort:** Nein, dann reicht die Einnahmen-Ausgaben-Rechnung (§ 4 Abs 3 EStG), außer Sie führen freiwillig Bücher. Pflicht
    wird es ab dem übernächsten Jahr, wenn Sie zwei Jahre hintereinander über der Grenze liegen: eine Million Euro für
    Geschäftsjahre ab Beginn 2027, davor 700 000 Euro. Schon im nächsten Jahr gilt sie ab 1 500 000 Euro (vor 2027: 1 000 000 Euro)
    in einem Jahr, und freie Berufe sowie Land- und Forstwirte sind ausgenommen (§ 189 Abs 4 UGB). -/
theorem frage_bilanzieren :
    pflicht ⟨2026, 1, 1⟩ (fun _ => 50000000) 5 = some false ∧
    pflicht ⟨2027, 1, 1⟩ (fun _ => 50000000) 5 = some false ∧
    pflicht ⟨2026, 1, 1⟩ (fun _ => 80000000) 5 = some true ∧
    pflicht ⟨2027, 1, 1⟩ (fun _ => 80000000) 5 = some false ∧
    pflicht ⟨2027, 1, 1⟩ (fun _ => 100000001) 5 = some true ∧
    pflicht ⟨2027, 1, 1⟩ (fun k => if k = 4 then 150000000 else 0) 5 = some true ∧
    pflicht ⟨2026, 1, 1⟩ (fun k => if k = 4 then 100000000 else 0) 5 = some true ∧
    (pflicht ⟨2027, 1, 1⟩ (fun _ => 50000000) 5).map (zulaessigFuer .sonstigerUnternehmer · false) = some true := by
  decide

open UGB.Rechnungslegung in
/-- **Frage:** Ich bin Einzelunternehmer, habe 2025 und 2026 jeweils 800 000 Euro umgesetzt und bilanziere. Muss ich das auch 2027?
    **Antwort:** Nein: Für Geschäftsjahre ab Beginn 2027 endet die Pflicht, wenn der Umsatz in den zwei Geschäftsjahren davor (bei
    Kalenderjahr 2025 und 2026) höchstens je eine Million Euro betrug (§ 189, § 906 Abs 58 UGB). Lag er in beiden darüber oder in
    einem bei mindestens 1 500 000 Euro, müssen Sie weiter bilanzieren; liegt sonst nur eines darüber, kann die Antwort offen sein.
    Haben Sie einen Gewerbebetrieb und wollen steuerlich bei der Gewinnermittlung nach § 5 EStG bleiben, beantragen Sie das in der
    Steuererklärung für das erste Jahr ohne Pflicht (§ 5 Abs 2 EStG); der Antrag gilt, bis Sie ihn widerrufen. Ohne Antrag gilt
    gewillkürtes Betriebsvermögen (nicht nötiges, aber bilanziertes Vermögen) als entnommen, was Steuer auslösen kann (EStR 2000
    Rz 430c). Freiwillig dürfen Sie weiter Bücher führen; klären Sie das vorher mit Ihrer Steuerberatung. -/
theorem frage_bilanzieren_ab_2027 :
    pflicht ⟨2026, 1, 1⟩ (fun _ => 80000000) 3 = some true ∧
    pflicht ⟨2027, 1, 1⟩ (fun _ => 80000000) 4 = some false ∧
    pflicht ⟨2027, 1, 1⟩ (fun _ => 110000000) 4 = some true ∧
    pflicht ⟨2027, 1, 1⟩ (fun k => if k = 2 then 150000000 else 80000000) 4 = some true ∧
    pflicht ⟨2027, 1, 1⟩ (fun k => if k = 3 then 150000000 else 80000000) 4 = some true ∧
    pflicht ⟨2027, 1, 1⟩ beispielGemischt 4 = none ∧
    EStG.GewinnRueckstellungen.antragWirkt 2027 none 2027 = true ∧
    (pflicht ⟨2027, 1, 1⟩ (fun _ => 80000000) 4).map (EStG.Gewinnermittlung.zulaessigFuer .sonstigerUnternehmer · true) = some false := by
  decide

/-! ## Mängelrüge -/

open UGB.Maengelruege in
/-- **Frage:** Ich habe als Unternehmer bei einem anderen Unternehmer Waren für meinen Betrieb gekauft
    und einen Mangel entdeckt. Muss ich ihn sofort rügen?
    **Antwort:** Nein, nicht sofort, aber binnen angemessener Frist (§ 377 Abs 1 UGB). Wer die Anzeige
    unterlässt, kann Gewährleistung, Schadenersatz wegen des Mangels selbst und die Irrtumsanfechtung
    nicht mehr geltend machen (Abs 2). Es genügt die rechtzeitige Absendung (Abs 4). Als Verbraucher
    müssen Sie nicht rügen, ebenso wenig, wenn der Verkäufer den Mangel vorsätzlich oder grob
    fahrlässig verursacht oder verschwiegen hat (Abs 5). Das Modell verwendet 14 Tage als angemessene
    Frist; das ist im Zweifel nach dem OGH (RS0122080, zu Abs 3) eine angemessene Frist. Angenommen: Der Verkäufer hat den
    Mangel weder vorsätzlich noch grob fahrlässig verursacht oder verschwiegen (Abs 5); das ist eine Wertung der Umstände.
    Bleibt sie offen, ist auch die Antwort offen (`ruegeOffen`), nur beim Verbraucherkauf nicht. -/
theorem frage_maengelruege :
    folge { beideUnternehmer := true, verkaeuferVorsatzOderGrobFahrlaessig := .nein } 10 14 = .ansprueche_erhalten ∧
    folge { beideUnternehmer := true, verkaeuferVorsatzOderGrobFahrlaessig := .nein } 20 14 = .ansprueche_verloren ∧
    folge { beideUnternehmer := false } 20 14 = .keineRuegeobliegenheit := by
  decide

/-! ## Betriebsanlagen -/

open GewO.Gastgarten76a in
/-- **Frage:** Darf der Gastgarten unter Ihrer Wohnung bis 23 Uhr offen haben?
    **Antwort:** Ja, an der Straße auch ohne eigene Genehmigung, wenn er vorher angezeigt ist und die Regeln einhält. Er hat höchstens 75 Plätze, gibt nur Speisen und Getränke aus und verbietet per Anschlag
    lautes Reden, Singen und Musizieren. Außerdem darf nichts Unzumutbares für die Nachbarn zu erwarten sein. Im Innenhof ist um 22 Uhr Schluss. Länger geht es mit einer Genehmigung oder wenn die Gemeinde
    es per Verordnung erlaubt. -/
theorem frage_gastgarten_bis_23 :
    betrieb ⟨2026, 12, 25⟩ musterGarten none 480 1380 .nein = some .genehmigungsfrei ∧
    anzeigeVorher ⟨2026, 12, 25⟩ ⟨2026, 4, 1⟩ ⟨2026, 5, 1⟩ = some .ja ∧
    anzeigeVorher ⟨2026, 12, 25⟩ ⟨2026, 5, 2⟩ ⟨2026, 5, 1⟩ = some .nein ∧
    betrieb ⟨2026, 12, 25⟩ { musterGarten with plaetze := 76 } none 480 1380 .nein = some .keineBefreiungNach76a ∧
    betrieb ⟨2026, 12, 25⟩ { musterGarten with strassenlage := false } none 540 1320 .nein = some .genehmigungsfrei ∧
    betrieb ⟨2026, 12, 25⟩ { musterGarten with strassenlage := false } none 540 1380 .ja = some .genehmigungErforderlich ∧
    betrieb ⟨2026, 12, 25⟩ { musterGarten with strassenlage := false } (some (540, 1380)) 540 1380 .ja = some .genehmigungsfrei := by
  decide

open GewO.Genehmigungspflicht74 in
/-- **Frage:** Sie ersetzen in Ihrem genehmigten Geschäft eine alte Maschine durch eine gleichartige neue. Brauchen Sie eine neue Genehmigung?
    **Antwort:** Nein, wenn die neue Maschine demselben Zweck dient und nicht wesentlich anders auf die Umgebung wirkt. Wirkt sie deutlich anders, etwa lauter, kann eine Genehmigung nötig sein. -/
theorem frage_neue_maschine :
    aenderungGenehmigungspflichtig ⟨2026, 12, 25⟩ true .ja (.gleichartigerErsatz .ja .ja) keineFreistellung = some .nein ∧
    aenderungGenehmigungspflichtig ⟨2026, 12, 25⟩ true .ja (.gleichartigerErsatz .ja .nein) keineFreistellung = some .ja := by
  decide

open GewO.Nachtraeglich79 in
/-- **Frage:** Sie sind neben eine schon genehmigte Fabrik gezogen, und sie ist Ihnen zu laut. Können Sie strengere Auflagen beantragen?
    **Antwort:** Nein, nicht für Genehmigungen von vor Ihrem Einzug: Den Antrag stellen nur Personen, die damals schon Nachbarn waren. Bei einer Änderung, die nach Ihrem Einzug genehmigt wurde, geht er.
    Die Behörde muss außerdem von sich aus einschreiten, wenn die Nachbarn nicht ausreichend geschützt sind. Für Zugezogene schreibt sie aber nur Auflagen gegen Gefahren für Leben und Gesundheit vor, oder
    gegen weitreichende Belastungen, soweit das verhältnismäßig ist. -/
theorem frage_zugezogen_laerm :
    nachbarAntragZulaessig ⟨2026, 12, 25⟩ .ja (nachbarImZeitpunkt ⟨2025, 6, 2⟩ ⟨2019, 3, 4⟩) = some .nein ∧
    nachbarAntragZulaessig ⟨2026, 12, 25⟩ .ja (nachbarImZeitpunkt ⟨2025, 6, 2⟩ ⟨2026, 3, 2⟩) = some .ja ∧
    verfahrenEinzuleiten ⟨2026, 12, 25⟩ .vonAmtsWegen = some .ja ∧
    auflagenVorzuschreiben ⟨2026, 12, 25⟩ .ja .nein true = some .ja ∧
    zugunstenZugezogener ⟨2026, 12, 25⟩ .ja .nein .nein = some .ja ∧
    zugunstenZugezogener ⟨2026, 12, 25⟩ .nein .ja .ja = some .ja ∧
    zugunstenZugezogener ⟨2026, 12, 25⟩ .nein .ja .nein = some .nein := by
  decide

open GewO.Erloeschen80 in
/-- **Frage:** Ihre genehmigte Werkstatt steht seit sechs Jahren völlig still. Gilt die Genehmigung noch?
    **Antwort:** Nein, in der Regel nicht: Bis Oktober 2026 erlosch sie nach mehr als fünf Jahren Stillstand, und die neue Siebenjahresfrist macht sie nicht wieder lebendig. Anders ist es, wenn die Frist
    auf Antrag verlängert wurde oder ein rechtzeitiger Antrag noch läuft. Erloschen ist sie nur, wenn alle für den Betrieb wichtigen Teile stillstanden. -/
theorem frage_werkstatt_leer :
    erloschenWegenUnterbrechung ⟨2026, 12, 25⟩ ⟨2020, 12, 21⟩ true ohneVerlaengerung = some .ja ∧
    erloschenWegenUnterbrechung ⟨2026, 12, 25⟩ ⟨2020, 12, 21⟩ true ⟨some ⟨2027, 12, 20⟩, none, none⟩ = some .nein ∧
    erloschenWegenUnterbrechung ⟨2026, 12, 25⟩ ⟨2020, 12, 21⟩ true ⟨none, some ⟨2025, 6, 2⟩, none⟩ = some .nein ∧
    erloschenWegenUnterbrechung ⟨2026, 12, 25⟩ ⟨2020, 12, 21⟩ false ohneVerlaengerung = some .nein := by
  decide

/-! ## Verkaufen an der Tür, am Automaten und auf der Werbefahrt -/

open GewO.Bestellungen54 in
/-- **Frage:** Ein Vertreter läutet bei Ihnen und will Ihnen Vitaminpillen verkaufen. Darf er das?
    **Antwort:** Nein. Wer Nahrungsergänzungsmittel verkaufen will, darf Sie dafür nicht zu Hause aufsuchen (§ 57 Abs 1 GewO). Dasselbe gilt etwa für Arzneimittel, Waffen oder Grabsteine. Auch eine Werbeparty für solche Waren ist verboten. -/
theorem frage_vertreter_vitaminpillen :
    aufsuchenWare ⟨2026, 11, 2⟩ .nahrungsergaenzungsmittel true true .nein = some .verboten := by
  decide +kernel

open GewO.AusserHaus50 in
/-- **Frage:** Dürfen Sie in Österreich Bier aus einem Automaten vor Ihrem Geschäft verkaufen?
    **Antwort:** Nein. Alkohol darf aus Automaten nur in Betriebsräumen verkauft werden (§ 52 Abs 2 GewO). Der Platz vor dem Geschäft ist kein Betriebsraum. Auch ein Raum nur mit Automaten ohne Personal zählt nach dem Verwaltungsgerichtshof nicht. -/
theorem frage_bierautomat :
    automatVerboten ⟨2026, 11, 2⟩ (.alkohol .nein) = some .unzulaessig := by
  decide +kernel

open GewO.Feilbieten53 in
/-- **Frage:** Sie führen eine Bäckerei und verkaufen Brot von Haus zu Haus. Brauchen Sie dafür eine Bewilligung der Gemeinde?
    **Antwort:** Nein. Bäckereien dürfen die Waren, die sie nach ihrer Gewerbeberechtigung verkaufen, von Haus zu Haus anbieten (§ 53a GewO). Andere dürfen Brot so nur mit einer Bewilligung der Gemeinde anbieten (§ 53 GewO). Die gibt es nur für kleine Betriebe mit eigenen Erzeugnissen. -/
theorem frage_brot_von_haus_zu_haus :
    darfAnbieten ⟨2026, 11, 2⟩ (.baeckerFleischerLebensmittel true) .andere = some true ∧
    darfAnbieten ⟨2026, 11, 2⟩ .anmeldungZ1 .andere = some false ∧
    darfAnbieten ⟨2026, 11, 2⟩ .keiner .andere = some false ∧
    darfAnbieten ⟨2026, 11, 2⟩ (.bewilligungZ2 true true) .andere = some true ∧
    bewilligungZuErteilen ⟨2026, 11, 2⟩ { beispielKleiner with kleinererUmfang := .nein } = some .nein ∧
    bewilligungZuErteilen ⟨2026, 11, 2⟩ { beispielKleiner with eigeneErzeugnisse := false } = some .nein := by
  decide +kernel

open GewO.Bestellungen54 in
/-- **Frage:** Bei einer Werbefahrt in Österreich sollen Sie gleich eine Bestellung für Waren unterschreiben. Darf der Händler sie dort annehmen?
    **Antwort:** Nein, bei Waren darf er das nicht (§ 59 GewO). Erlaubt wäre es etwa in seinem Geschäft oder auf einem Markt. Haben Sie schon unterschrieben, können Sie oft zurücktreten (§ 3 KSchG, oder binnen 14 Tagen nach § 11 FAGG, wenn dieses Gesetz für den Vertrag gilt). -/
theorem frage_werbefahrt_bestellung :
    entgegennahme ⟨2026, 11, 2⟩ .ware true .werbeveranstaltung = some .verboten ∧
    entgegennahme ⟨2026, 11, 2⟩ .ware true .messeOderMarkt = some .gestattet ∧
    bestellscheineDurchDritte ⟨2026, 11, 2⟩ true true = some .verboten ∧
    KSchG.Ruecktritt.hatRuecktrittsrecht { verbrauchergeschaeft := true, ort := .werbefahrt, gewOVerstoss := true } = true ∧
    FAGG.Verbraucherkauf.ruecktrittsfristTage
      { verbraucher := true, ort := .ausserhalbGeschaeftsraeume, erstabschluss := true, unerbetenerBesuchUnterDruck := false,
        ausnahme := .keine, ueberRuecktrittsrechtBelehrt := true, ueberRuecksendekostenBelehrt := true } ⟨2026, 11, 2⟩ = (14, 14) := by
  decide +kernel

/-! ## Betrieb weiterführen, Geschäftsführer und Nebenrechte -/

open GewO.Fortbetrieb41 in
/-- **Frage:** Sie erben die Tischlerei Ihres Ehepartners, haben aber keine Meisterprüfung. Dürfen Sie
    weitermachen?
    **Antwort:** Ja, aber erst nach der Verlassenschaft: Zuerst führt sie den Betrieb fort, Ihr Recht als
    überlebender Ehegatte beginnt, wenn ihres endet (§ 43 Abs 1 GewO). Den Fortbetrieb müssen Sie dann ohne unnötigen
    Aufschub der Bezirksverwaltungsbehörde anzeigen. Ohne die nötige Befähigung müssen Sie außerdem rasch einen
    gewerberechtlichen Geschäftsführer bestellen, eine Person, die für die fachlich richtige Arbeit und das
    Gewerberecht geradesteht; die Behörde kann auf Antrag darauf verzichten, wenn niemand gefährdet wird. -/
theorem frage_tischlerei_geerbt :
    fortbetriebsrecht ⟨2026, 12, 25⟩ ⟨.vonTodesWegen, true, false, false⟩ .ehegatteOderPartner = some .steht ∧
    geschaeftsfuehrerNoetig ⟨2026, 12, 25⟩ true false false true = some (.zuBestellen false) ∧
    nachsehbar ⟨2026, 12, 25⟩ true true .ja = some .ja := by
  decide

open GewO.Voraussetzungen8 in
/-- **Frage:** Ihre GmbH verliert den gewerberechtlichen Geschäftsführer. Müssen Sie sofort zusperren?
    **Antwort:** Nein, höchstens sechs Monate lang dürfen Sie weitermachen, bis ein neuer bestellt ist. Die
    Behörde muss die Frist verkürzen, wenn ohne Geschäftsführer Menschen besonders gefährdet sind. Das gilt
    auch, wenn Sie in den zwei Jahren davor zusammen länger als sechs Monate ohne waren. -/
theorem frage_geschaeftsfuehrer_weg :
    weiterausuebung9 ⟨2026, 12, 25⟩ ⟨2026, 10, 1⟩ .paragraf9OderAnderes none none = some .darfOhne ∧
    weiterausuebung9 ⟨2027, 6, 1⟩ ⟨2026, 10, 1⟩ .paragraf9OderAnderes none none = some .darfNicht ∧
    verkuerzungPflicht9 ⟨2026, 12, 25⟩ .nein true = some .zuVerkuerzen ∧
    verkuerzungPflicht9 ⟨2026, 12, 25⟩ .ja false = some .zuVerkuerzen := by
  decide

open GewO.Nebenrechte32 in
/-- **Frage:** Sie sind Tischler und sollen bei einem Auftrag auch ausmalen. Dürfen Sie das?
    **Antwort:** Ja, in Grenzen, wenn das Ausmalen Ihre eigene Arbeit sinnvoll ergänzt. Es darf höchstens 15
    Prozent des ganzen Auftrags ausmachen. Alle solchen Zusatzarbeiten zusammen dürfen höchstens 30 Prozent
    Ihres Jahresumsatzes erreichen. Der Kunde muss das Ausmalen bestellen, bevor er Ihre Arbeit abnimmt. -/
theorem frage_tischler_malt_aus :
    ergaenzungZulaessig ⟨2026, 12, 25⟩
      ⟨.ja, 3000000, 10000000, true, 150000, 1000000, .ziel (some ⟨2026, 12, 1⟩), ⟨2026, 11, 2⟩⟩ = some .ja ∧
    ergaenzungZulaessig ⟨2026, 12, 25⟩
      ⟨.ja, 3000000, 10000000, true, 150001, 1000000, .ziel (some ⟨2026, 12, 1⟩), ⟨2026, 11, 2⟩⟩ = some .nein ∧
    ergaenzungZulaessig ⟨2026, 12, 25⟩
      ⟨.ja, 3000000, 10000000, true, 150000, 1000000, .ziel (some ⟨2026, 12, 1⟩), ⟨2026, 12, 2⟩⟩ = some .nein := by
  decide

/-! ## Versicherungen, Personalverleih, Zahntechniker und Steinmetz -/

open GewO.VersicherungsvermittlerPflichten137b in
/-- **Frage:** Ein Versicherungsmakler verlangt Geld für die Beratung, obwohl Sie nichts vereinbart haben. Müssen Sie zahlen?
    **Antwort:** Nein. Ein Honorar für die Beratung muss vorher im Einzelnen vereinbart sein. Ohne diese Vereinbarung schulden Sie nichts.
    Kommt danach ein Vertrag zustande, fällt ein vereinbartes Honorar in Höhe der Provision weg. -/
theorem frage_makler_honorar_ohne_vereinbarung :
    honorarAnspruch ⟨2026, 12, 25⟩ false 20000 false none 0 = some 0 ∧
    honorarAnspruch ⟨2026, 12, 25⟩ true 20000 false none 0 = some 20000 ∧
    honorarAnspruch ⟨2026, 12, 25⟩ true 20000 true (some 20000) 0 = some 0 := by
  decide

open GewO.Versicherungsvermittlung137 in
/-- **Frage:** Ein Elektrohändler verkauft Ihnen zum Handy eine Versicherung. Braucht er dafür eine eigene Gewerbeberechtigung?
    **Antwort:** Nein, wenn er das als Nebentätigkeit macht, die Versicherung das Handy ergänzt und höchstens 600 Euro im Jahr kostet, soweit
    nichts anderes bestimmt ist. Sie muss Schäden, Defekte, Verlust oder Nichtbenutzung abdecken. Kostet sie mehr, gelten die Regeln für
    Versicherungsvermittler. -/
theorem frage_handy_versicherung_haendler :
    kleinvermittlungAusgenommen ⟨2026, 12, 25⟩ handy = some .ja ∧
    kleinvermittlungAusgenommen ⟨2026, 12, 25⟩ { handy with praemieCent := 5001 } = some .nein ∧
    kleinvermittlungAusgenommen ⟨2026, 12, 25⟩ { handy with ergaenzendeLeistung := false } = some .nein ∧
    kleinvermittlungAusgenommen ⟨2026, 12, 25⟩ { handy with deckung := .anderes } = some .nein ∧
    istVersicherungsvermittlung ⟨2026, 12, 25⟩ ⟨.abschlussVerwaltung, .keine, some handy⟩ = some .nein ∧
    istVersicherungsvermittlung ⟨2026, 12, 25⟩ ⟨.abschlussVerwaltung, .keine, none⟩ = some .ja := by
  decide +kernel

open GewO.Arbeitskraefte135 in
/-- **Frage:** Ihr Betrieb verleiht im Sommer zwei Monate lang Mitarbeiter an eine Partnerfirma derselben Branche. Brauchen Sie dafür
    das Gewerbe der Arbeitskräfteüberlassung?
    **Antwort:** Nein, wenn der Verleih vorübergehend ist, die Partnerfirma dasselbe Gewerbe ausübt und Ihr Betrieb seinen Charakter behält.
    Im Jahr dürfen es höchstens sechs Monate sein. Darüber hinaus brauchen Sie das Gewerbe. -/
theorem frage_sommerverleih_partnerfirma :
    arbeitskraefteUeberlassung ⟨2026, 12, 25⟩ arbeiter { keine with z1 := some ⟨.ja, .ja, .ja, 2027, [⟨⟨2027, 7, 1⟩, ⟨2027, 8, 31⟩⟩]⟩ } = some .keinReglementiertes ∧
    arbeitskraefteUeberlassung ⟨2026, 12, 25⟩ arbeiter { keine with z1 := some ⟨.ja, .nein, .ja, 2027, [⟨⟨2027, 7, 1⟩, ⟨2027, 8, 31⟩⟩]⟩ } = some .brauchtGewerbe ∧
    arbeitskraefteUeberlassung ⟨2026, 12, 25⟩ arbeiter { keine with z1 := some ⟨.nein, .ja, .ja, 2027, [⟨⟨2027, 7, 1⟩, ⟨2027, 8, 31⟩⟩]⟩ } = some .brauchtGewerbe ∧
    arbeitskraefteUeberlassung ⟨2026, 12, 25⟩ arbeiter { keine with z1 := some ⟨.ja, .ja, .nein, 2027, [⟨⟨2027, 7, 1⟩, ⟨2027, 8, 31⟩⟩]⟩ } = some .brauchtGewerbe ∧
    arbeitskraefteUeberlassung ⟨2026, 12, 25⟩ arbeiter { keine with z1 := some ⟨.ja, .ja, .ja, 2027, [⟨⟨2027, 1, 1⟩, ⟨2027, 7, 1⟩⟩]⟩ } = some .brauchtGewerbe := by
  decide +kernel

open GewO.Handwerk131 in
/-- **Frage:** Darf ein Zahntechniker bei Ihnen im Mund einen Abdruck machen?
    **Antwort:** Ja, im Einzelfall, aber nur in der Ordination Ihres Zahnarztes und in dessen Auftrag. Er braucht die Berechtigung zum
    Handwerk und die Meisterprüfung, und es geht um abnehmbaren Zahnersatz. Außerhalb der Ordination darf er das nicht. -/
theorem frage_zahntechniker_abdruck :
    zahntechnikerImMund ⟨2026, 12, 25⟩ muster148 .abformung = some .nebenrecht ∧
    zahntechnikerImMund ⟨2026, 12, 25⟩ { muster148 with einzelfall := false } .abformung = some .ausDieserStelleNicht ∧
    zahntechnikerImMund ⟨2026, 12, 25⟩ { muster148 with auftragDesZahnarztes := false } .abformung = some .ausDieserStelleNicht ∧
    zahntechnikerImMund ⟨2026, 12, 25⟩ { muster148 with handwerkBerechtigt := false } .abformung = some .ausDieserStelleNicht ∧
    zahntechnikerImMund ⟨2026, 12, 25⟩ { muster148 with meisterpruefungBestanden := false } .abformung = some .ausDieserStelleNicht ∧
    zahntechnikerImMund ⟨2026, 12, 25⟩ { muster148 with abnehmbarerZahnersatz := false } .abformung = some .ausDieserStelleNicht ∧
    zahntechnikerImMund ⟨2026, 12, 25⟩ { muster148 with ordinationDesBeauftragenden := false } .abformung = some .verboten := by
  decide

open GewO.Handwerk131 in
/-- **Frage:** Darf ein Steinmetz nach einem Todesfall unaufgefordert zu Ihnen kommen, um einen Grabstein zu verkaufen?
    **Antwort:** Nein. Er darf Hinterbliebene nur auf deren ausdrückliche Aufforderung hin aufsuchen. Bestellungen darf er in seinem Betrieb
    oder bei diesem erlaubten Besuch entgegennehmen. -/
theorem frage_steinmetz_nach_todesfall :
    aufsuchenHinterbliebene ⟨2026, 12, 25⟩ true true .keine = some .verboten ∧
    aufsuchenHinterbliebene ⟨2026, 12, 25⟩ true true .ausdruecklichAnDenBetrieb = some .gestattet ∧
    bestellungEntgegennehmen ⟨2026, 12, 25⟩ true .betriebsstaette = some .gestattet ∧
    bestellungEntgegennehmen ⟨2026, 12, 25⟩ true .beimZulaessigenBesuch = some .gestattet ∧
    bestellungEntgegennehmen ⟨2026, 12, 25⟩ true .anderswo = some .verboten := by
  decide

open GewO.Adressverlag151 in
/-- **Frage:** Sie stehen in der Robinson-Liste. Darf ein Adressverlag Ihnen trotzdem adressierte Werbung schicken?
    **Antwort:** Nein. Wer als Adressverlag arbeitet, darf Eingetragenen keine adressierte Werbung schicken. Er darf Ihre Daten dafür auch nicht weitervermitteln. Werbung ohne Ihre Anschrift ist davon nicht erfasst.
    Die Eintragung kostet nichts. -/
theorem frage_robinson_liste :
    werbungAnEingetragene ⟨2026, 12, 25⟩ true true = some .nein ∧ werbungAnEingetragene ⟨2026, 12, 25⟩ true false = some .offen ∧
    eintragungOrdnungsgemaess ⟨2026, 12, 25⟩ true false = some (.gilt true) ∧ eintragungOrdnungsgemaess ⟨2026, 12, 25⟩ true true = some (.gilt false) := by
  decide

open GewO.Personenbetreuung159 in
/-- **Frage:** Darf Ihre 24-Stunden-Betreuung Ihnen Insulin unter die Haut spritzen?
    **Antwort:** Ja, aber nur im Einzelfall, wenn ein Arzt oder nach ärztlicher Anordnung eine diplomierte Pflegekraft ihr die Aufgabe übertragen hat. Dafür muss sie dauernd oder regelmäßig in Ihrem
    Haushalt sein, dort höchstens drei Menschen betreuen und angeleitet werden. Die Übertragung ist befristet und in der Regel schriftlich. Sie darf solche Aufgaben außerdem nicht überwiegend erledigen. -/
theorem frage_betreuung_insulin :
    let t : Grundlagen.Datum := ⟨2026, 12, 25⟩
    let u := uebertragenUndUntergeordnet
    let a := alleBedingungen
    darf t (.aerztlich .subkutaneInjektion) u = some .ja ∧
    darf t (.aerztlich .subkutaneInjektion) { u with uebertragen := .nein } = some .ausDieserStelleNicht ∧
    darf t (.aerztlich .subkutaneInjektion) { u with imEinzelfall := .nein } = some .ausDieserStelleNicht ∧
    darf t (.aerztlich .subkutaneInjektion) { u with nichtUeberwiegend := .nein } = some .ausDieserStelleNicht ∧
    uebertragungErfuellt t .arzt a = some .ja ∧ uebertragungErfuellt t (.gehobenerDienst true) a = some .ja ∧
    uebertragungErfuellt t (.gehobenerDienst false) a = some .nein ∧ uebertragungErfuellt t .andere a = some .nein ∧
    uebertragungErfuellt t .arzt { a with regelmaessigAnwesend := false } = some .nein ∧
    uebertragungErfuellt t .arzt { a with privathaushalt := false } = some .nein ∧
    uebertragungErfuellt t .arzt { a with betreuteImHaushalt := 4 } = some .nein ∧
    uebertragungErfuellt t .arzt { a with anleitungUndFaehigkeit := false } = some .nein ∧
    uebertragungErfuellt t .arzt { a with befristet := false } = some .nein ∧
    uebertragungErfuellt t .arzt { a with schriftlichOderBegruendeteAusnahme := .nein } = some .nein := by
  decide

open GewO.Markt286 in
/-- **Frage:** Dürfen auf Ihrer Wiese jeden Samstag mehrere Leute einen Flohmarkt abhalten?
    **Antwort:** Nein, nicht ohne Verordnung der Gemeinde. Ein regelmäßiger Verkauf zu bestimmten Zeiten auf Ihrer Wiese ist ein Markt, auch wenn er Flohmarkt heißt. Anders ist es bei Bauernmärkten, auf
    denen Land- oder Forstwirte ihre eigenen Erzeugnisse verkaufen. Keine Märkte sind auch herkömmliche Wohltätigkeitsveranstaltungen von kurzer Dauer. -/
theorem frage_flohmarkt_wiese :
    einordnung ⟨2026, 12, 25⟩ wiese = some .markt ∧ einordnung ⟨2026, 12, 25⟩ { wiese with bezeichnungFlohmarkt := false } = some .markt ∧
    untersagt ⟨2026, 12, 25⟩ .markt false false = some .ja ∧
    einordnung ⟨2026, 12, 25⟩ { wiese with landForstwirteEigeneProduktion := true } = some .bauernmarkt ∧
    einordnung ⟨2026, 12, 25⟩ { wiese with kurzeDauer := .ja, herkoemmlich := .ja, wohltaetig := true } = some .wohltaetigkeit := by
  decide

open GewO.Handwerksrechte150 in
/-- **Frage:** Brauchen Sie für ein Nagelstudio eine Meisterprüfung?
    **Antwort:** Nein. Das Modellieren von Fingernägeln ist kein reglementiertes Gewerbe. Sie brauchen dafür also keinen Befähigungsnachweis. Kosmetikerinnen
    dürfen es ohnehin ausüben. -/
theorem frage_nagelstudio :
    keinReglementiertesGewerbe ⟨2026, 12, 25⟩ (.liste162 .fingernaegelModellieren) = some (.gilt true) ∧
    jedenfallsAuch ⟨2026, 12, 25⟩ .kosmetik .fingernaegelModellieren = some .ja := by
  decide

open GewO.Handwerksrechte150 in
/-- **Frage:** Darf Ihr Bäcker belegte Brote zum gleich Essen und eine Flasche Bier verkaufen?
    **Antwort:** Ja, in seinen Verkaufsräumen, solange der Betrieb eine Bäckerei bleibt. Er darf seine Erzeugnisse auch als Imbiss anrichten. Getränke ohne Alkohol und Bier gibt es dort nur in
    verschlossenen Gefäßen. Offenen Kaffee erlaubt ihm diese Regel nicht. -/
theorem frage_baecker_imbiss :
    darfAuch ⟨2026, 12, 25⟩ .baecker (.baeckerImbisseVerabreichen true .ja .ja) false false = some .ja ∧
    darfAuch ⟨2026, 12, 25⟩ .baecker (.verschlosseneGetraenkeUndBier .ja .ja .ja) false false = some .ja ∧
    darfAuch ⟨2026, 12, 25⟩ .baecker (.verschlosseneGetraenkeUndBier .ja .nein .ja) false false = some .ausDieserStelleNicht := by
  decide

open GewO.Entziehung87 in
/-- **Frage:** Sie wurden wegen Betrugs verurteilt. Verlieren Sie Ihre Gewerbeberechtigung automatisch?
    **Antwort:** Nein. Die Verurteilung allein genügt nicht: Sie muss Sie vom Gewerbe ausschließen, und es muss zu befürchten sein, dass Sie bei der Arbeit wieder so eine Tat begehen. Trifft beides zu,
    hat die Behörde Ihnen die Berechtigung in der Regel zu entziehen. -/
theorem frage_verurteilung_betrug :
    grundZ1 ⟨2026, 12, 25⟩ .ja .nein = some .nein ∧ grundZ1 ⟨2026, 12, 25⟩ .nein .ja = some .nein ∧
    grundZ1 ⟨2026, 12, 25⟩ .ja .ja = some .ja ∧
    entziehungFolge ⟨2026, 12, 25⟩ .z1 .nein ⟨false, false, .nein⟩ none = some .nichtAusDieserZiffer ∧
    entziehungFolge ⟨2026, 12, 25⟩ .z1 .ja ⟨false, false, .nein⟩ none = some .muss := by
  decide

open GewO.RuhenUndVersicherung93 in
/-- **Frage:** Sie wollen mit Ihrem Betrieb ein Jahr pausieren. Müssen Sie das melden?
    **Antwort:** Ja. Als Versicherungsvermittler, Immobilientreuhänder, Baumeister (auch mit Teilgewerbe daraus) oder Vermögensberater zeigen Sie es vorher der Behörde an, nachträglich ist das unwirksam.
    Alle anderen melden es binnen drei Wochen der Wirtschaftskammer. Für den Wiederbeginn gilt dasselbe. -/
theorem frage_pause_melden :
    zustaendigeStelle93 ⟨2026, 12, 25⟩ .versicherungsvermittler = some .behoerde ∧
    zustaendigeStelle93 ⟨2026, 12, 25⟩ .immobilientreuhaender = some .behoerde ∧
    zustaendigeStelle93 ⟨2026, 12, 25⟩ .baumeisterOderTeilgewerbe = some .behoerde ∧
    zustaendigeStelle93 ⟨2026, 12, 25⟩ .vermoegensberater = some .behoerde ∧
    zustaendigeStelle93 ⟨2026, 12, 25⟩ .sonstige = some .landeskammer ∧
    -- Ruhen ab 4. Jänner 2027
    anzeigeOrdnungsgemaess ⟨2026, 12, 25⟩ .baumeisterOderTeilgewerbe ⟨2027, 1, 4⟩ ⟨2027, 1, 5⟩ = some .nein ∧
    anzeigeOrdnungsgemaess ⟨2026, 12, 25⟩ .sonstige ⟨2027, 1, 4⟩ ⟨2027, 1, 25⟩ = some .ja ∧
    anzeigeOrdnungsgemaess ⟨2026, 12, 25⟩ .sonstige ⟨2027, 1, 4⟩ ⟨2027, 1, 26⟩ = some .nein ∧
    -- Wiederaufnahme am 1. Juli 2027
    anzeigeOrdnungsgemaess ⟨2026, 12, 25⟩ .baumeisterOderTeilgewerbe ⟨2027, 7, 1⟩ ⟨2027, 6, 30⟩ = some .ja ∧
    anzeigeOrdnungsgemaess ⟨2026, 12, 25⟩ .baumeisterOderTeilgewerbe ⟨2027, 7, 1⟩ ⟨2027, 7, 2⟩ = some .nein ∧
    anzeigeOrdnungsgemaess ⟨2026, 12, 25⟩ .sonstige ⟨2027, 7, 1⟩ ⟨2027, 7, 22⟩ = some .ja := by
  decide +kernel

open GewO.Nichtausuebung90a in
/-- **Frage:** In dem Lokal, das Sie vermieten wollen, ist noch der frühere Mieter mit seinem Gewerbe eingetragen. Können Sie das ändern lassen?
    **Antwort:** Ja, als Eigentümer können Sie bei der Behörde feststellen lassen, dass dort kein Gewerbe mehr ausgeübt wird. Sie sieht vor Ort nach, und Sie müssen sie hineinlassen. Läuft ein
    Gerichtsverfahren über die gewerbliche Nutzung des Lokals, geht der Antrag nicht. -/
theorem frage_alter_mieter_eingetragen :
    antragZulaessig ⟨2026, 12, 25⟩ ⟨.dinglichVerfuegungsberechtigt, true, true, false⟩ = some .zulaessig ∧
    antragZulaessig ⟨2026, 12, 25⟩ ⟨.dinglichVerfuegungsberechtigt, true, true, true⟩ = some .gesperrt ∧
    antragZurueckweisen ⟨2026, 12, 25⟩ .verweigert = some true := by
  decide

open GewO.Baumeister99 GewO.Nebenrechte32 in
/-- **Frage:** Sie sind Baumeister. Dürfen Sie auch die Elektroleitungen selbst verlegen?
    **Antwort:** Nein. Sie dürfen diese Arbeiten bei Ihrem Bau übernehmen, planen und leiten, verlegen muss sie aber ein befugter Elektrobetrieb. Kleine Ergänzungen zu Ihrer eigenen Leistung können als
    Nebenrecht erlaubt sein. -/
theorem frage_baumeister_elektro :
    uebernehmenPlanenLeiten ⟨2026, 12, 25⟩ true = some (.gilt true) ∧
    ausfuehrungsrecht ⟨2026, 12, 25⟩ .anderes true = some .ueberBefugte ∧
    ergaenzungZulaessig ⟨2026, 12, 25⟩
      ⟨.ja, 3000000, 10000000, true, 150000, 1000000, .ziel (some ⟨2026, 12, 1⟩), ⟨2026, 11, 2⟩⟩ = some .ja := by
  decide

/-! ## Gastgewerbe, Sperrstunde, Rauchfangkehrer und Inkasso -/

open GewO.Gastgewerbe111 in
/-- **Frage:** Sie wollen ein kleines Café mit acht Sitzplätzen eröffnen. Brauchen Sie dafür eine
    Befähigungsprüfung?
    **Antwort:** Nein, wenn Sie nur einfache Speisen, alkoholfreie Getränke und Bier in verschlossenen
    Flaschen oder Dosen anbieten. Eine Gewerbeberechtigung brauchen Sie trotzdem. Mit neun Plätzen oder mit
    Wein brauchen Sie den Befähigungsnachweis. -/
theorem frage_kleines_cafe :
    einstufung ⟨2026, 12, 25⟩ (.verabreichungAusschank .ja) (.kleinbetrieb .ja true true 8) .nein = some .gastgewerbeOhneBefaehigungsnachweis ∧
    einstufung ⟨2026, 12, 25⟩ (.verabreichungAusschank .ja) (.kleinbetrieb .ja true true 9) .nein = some .gastgewerbeMitBefaehigungsnachweis ∧
    einstufung ⟨2026, 12, 25⟩ (.verabreichungAusschank .ja) (.kleinbetrieb .ja false true 8) .nein = some .gastgewerbeMitBefaehigungsnachweis := by
  decide

open GewO.Gastgewerbe111 in
/-- **Frage:** Muss Ihr Lokal ein alkoholfreies Getränk anbieten, das nicht teurer ist als das Bier?
    **Antwort:** Ja. Ein Lokal mit Alkoholausschank muss sogar zwei Sorten kalter alkoholfreier Getränke so billig anbieten. Verglichen wird je Liter mit
    dem billigsten kalten alkoholischen Getränk. Obstwein zählt dabei nicht. Diese zwei Sorten muss das Lokal besonders kennzeichnen. -/
theorem frage_alkoholfreie_preisgrenze :
    preisbefund ⟨2026, 12, 25⟩ (karte 400) = some .erfuellt ∧
    preisbefund ⟨2026, 12, 25⟩ (karte 401) = some .verletzt ∧
    preisbefund ⟨2026, 12, 25⟩ (karte 400 |>.filter (fun g => !g.alkoholisch)) = some .keinAlkohol ∧
    preisbefund ⟨2026, 12, 25⟩ (karte 400 ++ [⟨4, 10, 1000, true, true, true, false⟩]) = some .erfuellt ∧
    preisbefund ⟨2026, 12, 25⟩ (karte 400 |>.filter (fun g => g.sorte != 2)) = some .verletzt ∧
    guenstigeGekennzeichnet ⟨2026, 12, 25⟩ (karte 400) = some true ∧
    guenstigeGekennzeichnet ⟨2026, 12, 25⟩ (karte 400 |>.map (fun g => { g with gekennzeichnet := false })) = some false := by
  decide +kernel

open GewO.Sperrstunde113 in
/-- **Frage:** Sie wohnen über einem Lokal, und die Gäste lärmen nachts auf der Straße. Kann die Gemeinde
    die Sperrstunde vorverlegen?
    **Antwort:** Ja, wenn die Nachbarschaft wiederholt unzumutbar belästigt wird. Vorher muss ein
    Sachverständiger befragt werden. Sie können das bei der Gemeinde anregen. -/
theorem frage_laerm_vor_dem_lokal :
    vorschreibungZulaessig ⟨2026, 12, 25⟩ ⟨.ja, false, .nein⟩ true = some .ja ∧
    vorschreibungZulaessig ⟨2026, 12, 25⟩ ⟨.ja, false, .nein⟩ false = some .nein ∧
    nachbarBeteiligte ⟨2026, 12, 25⟩ true true = some true := by
  decide

open GewO.Rauchfangkehrer120 in
/-- **Frage:** Dürfen Sie Ihren Rauchfangkehrer wechseln?
    **Antwort:** Ja, aber nicht während der Heizperiode. Der Wechsel muss spätestens vier Wochen vor dem nächsten Kehrtermin geschehen. In ein anderes
    Kehrgebiet dürfen Sie jedenfalls wechseln, wenn es in Ihrem höchstens zwei Rauchfangkehrer gibt. Gibt es mehr, ist das für sicherheitsrelevante
    Arbeiten offen. -/
theorem frage_rauchfangkehrer_wechseln :
    wechselZulaessig ⟨2027, 1, 15⟩ ⟨false, false, 5, .sicherheitsrelevant⟩ ⟨2027, 2, 1⟩ ⟨2027, 3, 1⟩ = some .ja ∧
    wechselZulaessig ⟨2027, 1, 15⟩ ⟨true, false, 5, .sicherheitsrelevant⟩ ⟨2027, 2, 1⟩ ⟨2027, 3, 1⟩ = some .nein ∧
    wechselZulaessig ⟨2027, 1, 15⟩ ⟨false, false, 5, .sicherheitsrelevant⟩ ⟨2027, 2, 2⟩ ⟨2027, 3, 1⟩ = some .nein ∧
    wechselZulaessig ⟨2027, 1, 15⟩ ⟨false, true, 2, .sicherheitsrelevant⟩ ⟨2027, 2, 1⟩ ⟨2027, 3, 1⟩ = some .ja ∧
    wechselZulaessig ⟨2027, 1, 15⟩ ⟨false, true, 5, .sicherheitsrelevant⟩ ⟨2027, 2, 1⟩ ⟨2027, 3, 1⟩ = some .offen := by
  decide +kernel

open GewO.Beratung118 in
/-- **Frage:** Darf ein Inkassobüro Sie klagen?
    **Antwort:** Nein. Es darf fremde Forderungen nicht vor Gericht eintreiben und sie sich nicht abtreten lassen. Außergerichtlich darf das Büro Sie
    mahnen, außer bei bestrittenem Schadenersatz ohne Vertrag. -/
theorem frage_inkassobuero_klage :
    inkassoDarf ⟨2026, 12, 25⟩ .gerichtlichEintreiben = some .verboten ∧
    inkassoDarf ⟨2026, 12, 25⟩ .abtretenLassen = some .verboten ∧
    inkassoDarf ⟨2026, 12, 25⟩ (.einziehen false .nein) = some .gestattet ∧
    inkassoDarf ⟨2026, 12, 25⟩ (.einziehen true .nein) = some .verboten := by
  decide

open GewO.Strafen366 in
/-- **Frage:** Ein Elektriker ohne Gewerbeberechtigung installiert bei Ihnen. Droht eine Strafe?
    **Antwort:** Ja. Ihm droht eine Geldstrafe bis zu 3 600 Euro. Auch Sie können bis zu 2 180 Euro zahlen, wenn Sie es wissen mussten und keinen triftigen Grund hatten. -/
theorem frage_elektriker_ohne_gewerbeschein :
    unbefugt ⟨2026, 12, 25⟩ ⟨.reglementiert, false, false, .nein⟩ = some (.nach366 .z1) ∧
    strafrahmen ⟨2026, 12, 25⟩ .p366 = some ⟨0, 360000⟩ ∧
    z54Erfuellt ⟨2026, 12, 25⟩ ⟨true, .nein, .ja, .nein⟩ = some .ja ∧
    z54Erfuellt ⟨2026, 12, 25⟩ ⟨true, .ja, .ja, .nein⟩ = some .nein ∧
    z54Erfuellt ⟨2026, 12, 25⟩ ⟨true, .nein, .nein, .nein⟩ = some .nein ∧
    strafrahmen ⟨2026, 12, 25⟩ .p367 = some ⟨0, 218000⟩ := by
  decide

open GewO.Verantwortung370 in
/-- **Frage:** Ihr angemeldeter Geschäftsführer verstößt gegen die Gewerbeordnung. Werden auch Sie bestraft?
    **Antwort:** Nein, grundsätzlich trifft die Geldstrafe den Geschäftsführer. Sie zahlen aber zusätzlich, wenn Sie den Verstoß wissentlich dulden. Dasselbe gilt, wenn Sie ihn nicht sorgfältig ausgewählt haben. -/
theorem frage_geschaeftsfuehrer_fehler :
    strafadressat ⟨2026, 12, 25⟩ true true true false = some .geschaeftsfuehrer ∧
    inhaberNebenGf ⟨2026, 12, 25⟩ .nein .nein = some .nein ∧
    inhaberNebenGf ⟨2026, 12, 25⟩ .ja .nein = some .ja ∧
    inhaberNebenGf ⟨2026, 12, 25⟩ .nein .ja = some .ja := by
  decide

open GewO.BeratungStattStrafe371b in
/-- **Frage:** Sie halten in Ihrer Betriebsanlage eine Auflage knapp nicht ein. Muss die Behörde sofort strafen?
    **Antwort:** Nein, zuerst muss sie beraten, wenn die Sache wenig wiegt und Ihre Schuld leicht ist. Halten Sie dann die gesetzte Frist zur Behebung ein, wird das Behobene nicht mehr verfolgt. Das gilt nicht, wenn Menschen oder Sachen geschädigt wurden. Es gilt auch nicht bei einer einschlägigen Vorstrafe oder einer Beratung dazu in den letzten drei Jahren. Es gibt weitere Ausnahmen. -/
theorem frage_kleiner_verstoss_beraten :
    beratungNoetig ⟨2026, 12, 25⟩ (.nach367 .z25) .ja .ja .ja ohneAusschluss = some .ja ∧
    verfolgungUnzulaessig .ja true = .ja ∧
    intensitaetGering .ja true .ja = .nein ∧
    beratungNoetig ⟨2026, 12, 25⟩ (.nach367 .z25) .ja .ja .ja ⟨false, some ⟨2025, 1, 1⟩, false, false, false⟩ = some .nein ∧
    beratungNoetig ⟨2026, 12, 25⟩ (.nach367 .z25) .ja .ja .ja ⟨false, none, true, false, false⟩ = some .nein ∧
    beratungNoetig ⟨2026, 12, 25⟩ (.nach367 .z25) .ja .ja .ja ⟨false, none, false, true, false⟩ = some .nein := by
  decide +kernel

open GewO.Dienstleistung373a in
/-- **Frage:** Darf ein Handwerker aus Bayern gelegentlich in Salzburg arbeiten?
    **Antwort:** Ja, vorübergehend und gelegentlich. Den österreichischen Befähigungsnachweis braucht er nicht, wenn sein Beruf in Deutschland reglementiert ist. Sonst reicht ein Jahr Ausübung in den letzten zehn Jahren. Bei reglementierten Gewerben muss er die Tätigkeit vorher beim Ministerium anzeigen. Bei manchen davon muss er erst die Antwort abwarten; kommt zwei Monate nach den vollständigen Unterlagen keine, darf er anfangen. -/
theorem frage_handwerker_aus_bayern :
    darfDienstleisten ⟨2026, 12, 25⟩ ⟨.ewrStaatsangehoeriger, true, .ja, 20⟩ = some .ja ∧
    befaehigungsnachweisEntfaellt ⟨2026, 12, 25⟩ true 0 = some (.gilt true) ∧
    befaehigungsnachweisEntfaellt ⟨2026, 12, 25⟩ false 12 = some (.gilt true) ∧
    anzeigeNoetig ⟨2026, 12, 25⟩ true false = some true ∧
    pruefpflichtig ⟨2026, 12, 25⟩ ⟨62, false, false, true, false⟩ = some true ∧
    darfBeginnen ⟨2027, 3, 1⟩ ⟨2027, 3, 10⟩ .keine = some .nein ∧
    darfBeginnen ⟨2027, 3, 1⟩ ⟨2027, 5, 4⟩ .keine = some .ja := by
  decide +kernel

open GewO.Verdachtsmeldung365t in
/-- **Frage:** Darf Ihr Goldhändler Ihnen sagen, dass er Sie wegen Geldwäscheverdachts gemeldet hat?
    **Antwort:** Nein. Ein Händler, der zur Geldwäschevorsorge verpflichtet ist, darf weder Ihnen noch Dritten davon erzählen. Die Behörde darf er informieren. Wer in gutem Glauben meldet, haftet dafür nicht. -/
theorem frage_meldung_verraten :
    weitergabe ⟨2026, 12, 25⟩ .andererGewerbetreibender .kunde = some .verboten ∧
    weitergabe ⟨2026, 12, 25⟩ .andererGewerbetreibender .dritter = some .verboten ∧
    weitergabe ⟨2026, 12, 25⟩ .andererGewerbetreibender .behoerde = some .erlaubt ∧
    haftungGutglaeubig ⟨2026, 12, 25⟩ true .ja false false = some .keineHaftungKeinVerstoss := by
  decide

open GewO.Altanlagen376 in
/-- **Frage:** Ihre Werkstatt stand schon am 1. August 1974 und brauchte damals keine Genehmigung als Betriebsanlage. Brauchen Sie nachträglich eine, weil erst die neue Gewerbeordnung sie verlangt?
    **Antwort:** Nein. Die Behörde darf Ihnen trotzdem nachträglich Auflagen erteilen. Spätere Änderungen können eine Genehmigung brauchen. -/
theorem frage_alte_werkstatt_genehmigung :
    altErrichteteAnlage ⟨2026, 12, 25⟩ true false true = some .ohneGenehmigungMit79und81 ∧
    GewO.Nachtraeglich79.auflagenVorzuschreiben ⟨2026, 12, 25⟩ .ja .nein true = some .ja ∧
    GewO.Genehmigungspflicht74.aenderungNachAbs1 ⟨2026, 12, 25⟩ true .ja = some .ja := by
  decide

open GewO.Neuregelungen376 in
/-- **Frage:** Sie haben die Meisterprüfung in einem Gewerbe, das inzwischen kein Handwerk mehr ist. Dürfen Sie „Meister“ vor Ihren Namen setzen?
    **Antwort:** Ja. Das Gesetz nennt diesen Fall ausdrücklich. Sie dürfen den Titel vor dem Namen führen und in amtliche Urkunden eintragen lassen. -/
theorem frage_meistertitel_alte_pruefung :
    meisterRechte ⟨2026, 12, 25⟩ false true = some .ja ∧
    GewO.Meisterpruefung20.meisterBezeichnung ⟨2026, 12, 25⟩ true = some .berechtigt := by
  decide

open GewO.Altberechtigungen376 in
/-- **Frage:** Dürfen Sie die Ausübung Ihrer Gewerbeberechtigung heute an einen neuen Pächter übertragen?
    **Antwort:** Nein. Seit 1. August 2002 darf kein Pächter neu bestellt werden. Eine damals schon laufende Pacht läuft weiter. Ihr Lokal dürfen Sie verpachten.
    Wer dort ein Gewerbe ausübt, muss es aber selbst anmelden. -/
theorem frage_neuer_paechter :
    neuerPaechter ⟨2026, 12, 25⟩ ⟨2026, 12, 25⟩ = some .verletzt ∧
    bestehendePacht ⟨2026, 12, 25⟩ true = some .bisherigeVorschriftenWeiter ∧
    GewO.Gewerbe.ausuebung .freiesGewerbe {} false false = .anmeldungFehlt := by
  decide

open GewO.GefaehrlicheStoffeAnlage5 GewO.Unfallbetrieb84b GewO.UnfallPflichten84d in
/-- **Frage:** Ab wie viel Flüssiggas gelten für Ihren Betrieb die Regeln gegen schwere Unfälle?
    **Antwort:** Ab 50 Tonnen. Ab 200 Tonnen brauchen Sie zusätzlich einen Sicherheitsbericht und einen internen Notfallplan. Lagern Sie auch andere gefährliche Stoffe, kann schon weniger Flüssiggas genügen. -/
theorem frage_fluessiggas_schwelle :
    schwellen ⟨2026, 12, 25⟩ (some .fluessiggasUndErdgas) [.p2] = some (some ⟨50000, 200000⟩) ∧
    ((mengenlage ⟨2026, 12, 25⟩ 49999 ⟨50000, 200000⟩ []).bind (klasse ⟨2026, 12, 25⟩)) = some .keine ∧
    ((mengenlage ⟨2026, 12, 25⟩ 50000 ⟨50000, 200000⟩ []).bind (klasse ⟨2026, 12, 25⟩)) = some .untere ∧
    ((mengenlage ⟨2026, 12, 25⟩ 200000 ⟨50000, 200000⟩ []).bind (klasse ⟨2026, 12, 25⟩)) = some .obere ∧
    nurObere .bericht = true ∧ nurObere .notfallplan = true ∧
    ((mengenlage ⟨2026, 12, 25⟩ 40000 ⟨50000, 200000⟩ [⟨.physikalisch, 40000, ⟨50000, 200000⟩⟩, ⟨.physikalisch, 10000, ⟨50000, 200000⟩⟩]).bind (klasse ⟨2026, 12, 25⟩)) = some .untere := by
  decide

open GewO.Anmeldung339 in
/-- **Frage:** Sie haben Ihr Gewerbe online angemeldet. Dürfen Sie gleich anfangen?
    **Antwort:** Meistens ja, wenn Sie alle Voraussetzungen erfüllen und alle Unterlagen bei der Behörde sind. Manche Gewerbe dürfen Sie erst später ausüben: Baumeister erst mit dem Bescheid, den niemand mehr anfechten kann
    (‚rechtskräftig‘). Versicherungsvermittler erst mit der Eintragung im Gewerberegister. Bei manchen Berufen wartet nur eine Tätigkeit, etwa die Kreditvermittlung. -/
theorem frage_gewerbeanmeldung_anfangen :
    darfBeginnen ⟨2027, 1, 15⟩ 1 .ja (some ⟨2027, 1, 15⟩) none .gewoehnlich = some (.gilt .ja) ∧
    darfBeginnen ⟨2027, 1, 15⟩ 1 .ja none none .gewoehnlich = some (.gilt .nein) ∧
    darfBeginnen ⟨2027, 1, 15⟩ 5 .ja (some ⟨2027, 1, 15⟩) none .gewoehnlich = some (.gilt .nein) ∧
    darfBeginnen ⟨2027, 1, 15⟩ 76 .ja (some ⟨2027, 1, 15⟩) none (.versicherungsvermittlung none) = some (.gilt .nein) ∧
    darfBeginnen ⟨2027, 1, 15⟩ 1 .ja (some ⟨2027, 1, 15⟩) none (.kreditvermittlung none) = some (.gilt .nein) := by
  decide +kernel

open GewO.Kontrolle338 in
/-- **Frage:** Darf die Gewerbebehörde ohne Ankündigung in Ihren Betrieb kommen?
    **Antwort:** Ja, während Ihrer Betriebszeiten, soweit es zur Kontrolle der Gewerbevorschriften nötig ist. Spätestens beim Betreten muss man Sie oder Ihre Vertretung verständigen. Außerhalb der Betriebszeiten erlaubt
    dieses Recht kein Betreten. Ob ein anderes Gesetz es erlaubt, ist damit nicht gesagt. -/
theorem frage_gewerbekontrolle_ohne_ankuendigung :
    betretenBefugt ⟨2027, 1, 15⟩ .behoerdenorgan .betrieb .ja true = some (.gilt .ja) ∧
    betretenBefugt ⟨2027, 1, 15⟩ .behoerdenorgan .betrieb .nein true = some (.gilt .nein) ∧
    verstaendigungGewahrt ⟨2027, 1, 15⟩ true .beimBetreten = some true ∧
    verstaendigungGewahrt ⟨2027, 1, 15⟩ true .danach = some false ∧
    betretenBefugt ⟨2027, 1, 15⟩ .behoerdenorgan .betrieb .ja false = some .nichtGeregelt := by
  decide

open GewO.Nachbarn356 in
/-- **Frage:** Neben Ihrem Haus soll eine Werkstatt genehmigt werden. Müssen Sie zur Verhandlung kommen, um Ihre Rechte als Nachbar zu behalten?
    **Antwort:** Nein. Es genügt, wenn Sie Ihre Bedenken (‚Einwendungen‘) schriftlich spätestens am Tag davor während der Amtsstunden abgeben. Tun Sie gar nichts und war die Verhandlung richtig bekannt gemacht, dürfen Sie
    danach nicht mehr mitreden (Verlust der ‚Parteistellung‘). -/
theorem frage_nachbar_werkstatt_verhandlung :
    parteistellung356 ⟨2027, 1, 15⟩ ⟨true, true, true, true, false⟩ .ja
      { bekannt := false, verstaendigtRechtzeitig := false, einwendung := .vorVerhandlung (AustrianLawLean.AVG.Fristen.tagNr 2027 2 10) true,
        projektErheblichGeaendert := false, nachtrag := .nein } (AustrianLawLean.AVG.Fristen.tagNr 2027 2 11) = some .ja ∧
    parteistellung356 ⟨2027, 1, 15⟩ ⟨true, true, true, true, false⟩ .ja
      { bekannt := false, verstaendigtRechtzeitig := false, einwendung := .keine, projektErheblichGeaendert := false, nachtrag := .nein }
      (AustrianLawLean.AVG.Fristen.tagNr 2027 2 11) = some .nein := by
  decide +kernel

open GewO.Anzeigen345 in
/-- **Frage:** Sie haben eine Änderung Ihrer genehmigten Betriebsanlage angezeigt. Dürfen Sie die geänderte Anlage gleich betreiben?
    **Antwort:** Nein, erst nach dem Bescheid, mit dem die Behörde Ihre Anzeige zur Kenntnis nimmt. Das gilt für Änderungen, die die Nachbarn nicht stärker belasten und die Sie vorher anzeigen müssen. Die Behörde hat dafür
    zwei Monate Zeit. Für andere Änderungen gelten andere Regeln. -/
theorem frage_betriebsanlage_nach_anzeige_betreiben :
    betriebDerAenderungErlaubt ⟨2027, 1, 15⟩ none = some .nein ∧
    betriebDerAenderungErlaubt ⟨2027, 1, 15⟩ (some ⟨2027, 1, 10⟩) = some .ja ∧
    bescheidRechtzeitig ⟨2027, 1, 15⟩ ⟨2027, 1, 15⟩ ⟨2027, 3, 15⟩ = some .ja ∧
    bescheidRechtzeitig ⟨2027, 1, 15⟩ ⟨2027, 1, 15⟩ ⟨2027, 3, 16⟩ = some .nein := by
  decide +kernel

open GewO.Pruefung350 in
/-- **Frage:** Reicht es, sich eine Woche vor der Meisterprüfung anzumelden?
    **Antwort:** Nein. Die Anmeldung muss spätestens sechs Wochen vor dem festgesetzten Termin bei der Meisterprüfungsstelle sein. -/
theorem frage_meisterpruefung_anmeldefrist :
    anmeldungZurPruefungRechtzeitig ⟨2027, 1, 15⟩ ⟨2027, 6, 15⟩ ⟨2027, 6, 8⟩ = some .nein ∧
    anmeldungZurPruefungRechtzeitig ⟨2027, 1, 15⟩ ⟨2027, 6, 15⟩ ⟨2027, 4, 30⟩ = some .ja := by
  decide +kernel

/-! ## Gewerberegister, Betriebsanlagen und Geldwäsche -/

open GewO.GisaAuskunft365c in
/-- **Frage:** Kann jeder nachsehen, wo Sie wohnen, wenn Sie ein Gewerbe haben?
    **Antwort:** Nicht immer. Ihre Wohnanschrift erfährt nur, wer ein berechtigtes Interesse glaubhaft macht. Den Standort Ihres Gewerbes kann aber jeder sehen. Ist das Ihre Wohnung, steht diese Adresse
    öffentlich. -/
theorem frage_wohnanschrift_im_gewerberegister :
    auskunft ⟨2026, 12, 25⟩ (.jedermann .nein) (.natuerlichAbs2 .z4Wohnanschrift) = some .nein ∧
    auskunft ⟨2026, 12, 25⟩ (.jedermann .ja) (.natuerlichAbs2 .z4Wohnanschrift) = some .ja ∧
    auskunft ⟨2026, 12, 25⟩ (.jedermann .nein) (.natuerlichAbs1 .z6Standorte) = some .ja := by
  decide

open GewO.Zwangsmassnahmen360 in
/-- **Frage:** Darf die Behörde Ihren Betrieb sofort schließen?
    **Antwort:** Ja, in bestimmten Fällen. Arbeiten Sie offenkundig ohne Gewerbeberechtigung, muss sie schließen. Bei Gefahr für Menschen darf sie handeln, wenn das sofort erforderlich ist und jemand vom Betrieb
    vorher verständigt wurde. Binnen eines Monats muss dann ein schriftlicher Bescheid folgen, sonst gilt die Maßnahme als aufgehoben. -/
theorem frage_betrieb_sofort_schliessen :
    sofortAbs3 ⟨2026, 12, 25⟩ .ohneBerechtigung366Z1 .ja = some .schliessungPflicht ∧
    sofortAbs4 ⟨2026, 12, 25⟩ { musterLage with gefahr := .ja } .ja .inhaberStellvertreterEigentuemer = some .darf ∧
    sofortAbs4 ⟨2026, 12, 25⟩ { musterLage with gefahr := .ja } .nein .inhaberStellvertreterEigentuemer = some .nichtNachDiesemSatz ∧
    sofortAbs4 ⟨2026, 12, 25⟩ { musterLage with gefahr := .ja } .ja .niemand = some .nichtNachDiesemSatz ∧
    stand ⟨2026, 12, 25⟩ ⟨2027, 3, 1⟩ .keiner ⟨2027, 4, 2⟩ = some .aufgehoben := by
  decide

open GewO.Vereinfacht359b in
/-- **Frage:** Neben Ihnen wird ein kleines Lokal im vereinfachten Verfahren genehmigt. Können Sie sich wehren?
    **Antwort:** Ja. Sie dürfen sich in der bekannt gegebenen Frist zur Anlage äußern. Partei sind Sie aber nur zur Frage, ob dieses vereinfachte Verfahren zulässig ist. Die Frist beträgt höchstens drei Wochen.
    Erheben Sie dazu nichts, endet Ihre Parteistellung, wenn die Bekanntgabe darauf hingewiesen hat. -/
theorem frage_nachbar_vereinfachtes_verfahren :
    anhoerungOffen ⟨2027, 1, 1⟩ ⟨2027, 1, 8⟩ 21 ⟨2027, 1, 29⟩ = some true ∧
    parteistellung ⟨2027, 1, 1⟩ ⟨2027, 1, 8⟩ 21 true ⟨none, .nein⟩ ⟨2027, 1, 29⟩ = some .nurZurZulaessigkeit ∧
    parteistellung ⟨2027, 1, 1⟩ ⟨2027, 1, 8⟩ 21 true ⟨none, .nein⟩ ⟨2027, 1, 30⟩ = some .beendet ∧
    bekanntgabeZulaessig ⟨2027, 1, 1⟩ muster 22 = some .nein := by
  decide

open GewO.Sorgfalt365o GewO.Geldwaesche365m in
/-- **Frage:** Sie kaufen ein Auto um 12 000 Euro in bar. Muss der Händler Ihren Ausweis prüfen?
    **Antwort:** Ja. Ab 10 000 Euro in bar muss ein Händler Ihre Identität prüfen. Bei reiner Überweisung verpflichtet ihn die Gewerbeordnung dazu nicht. -/
theorem frage_auto_bar_ausweis :
    (haendlerBar ⟨2026, 12, 25⟩ .bargeld [1200000] .nein).bind (fun w => anlaesse ⟨2026, 12, 25⟩ w (.handelBar 1200000) false false) = some (.anlaesse [.z3Handel]) ∧
    (haendlerBar ⟨2026, 12, 25⟩ .bargeld [999999] .nein).bind (fun w => anlaesse ⟨2026, 12, 25⟩ w (.handelBar 999999) false false) = some .nichtVerpflichtet ∧
    (haendlerBar ⟨2026, 12, 25⟩ .unbar [2000000] .nein).bind (fun w => anlaesse ⟨2026, 12, 25⟩ w (.gelegentlich 2000000) false false) = some .nichtVerpflichtet ∧
    (bestandteile ⟨2026, 12, 25⟩ false).map (·.contains .kundenidentitaet) = some true := by
  decide

open GewO.Aussenaggregat358a in
/-- **Frage:** Sie wollen am Geschäft ein Klimagerät montieren. Brauchen Sie dafür eine Genehmigung der ganzen Anlage?
    **Antwort:** Nicht unbedingt. Stört nur der Lärm des Außengeräts, können Sie seit 30. Oktober 2026 beantragen, dass nur dieser Lärm geprüft wird. Haben Sie schon eine Anlagengenehmigung, geht das nicht; dann
    kann eine Änderung der Genehmigung nötig sein. Stört auch anderes, muss die Anlage genehmigt werden. -/
theorem frage_klimageraet_genehmigung :
    ausgang ⟨2026, 12, 25⟩ true muster musterPruefung = some .keineGenehmigungMitMassnahmen ∧
    ausgang ⟨2026, 12, 25⟩ true { muster with genehmigungBesteht := true } musterPruefung = some .zurueckweisen ∧
    GewO.Genehmigungspflicht74.aenderungNachAbs1 ⟨2026, 12, 25⟩ true .ja = some .ja ∧
    GewO.Genehmigungspflicht74.aenderungNachAbs1 ⟨2026, 12, 25⟩ true .nein = some .nein ∧
    ausgang ⟨2026, 12, 25⟩ true muster { musterPruefung with andereAuswirkungen := .ja } = some .genehmigungspflichtig ∧
    ausgang ⟨2026, 10, 29⟩ true muster musterPruefung = none := by
  decide

end AustrianLawLean.Fragen.Gewerbe
