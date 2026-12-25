import AustrianLawLean.GewO.Gewerbe
import AustrianLawLean.UStG.Kleinunternehmer
import AustrianLawLean.UGB.Rechnungslegung
import AustrianLawLean.UGB.Maengelruege
import AustrianLawLean.EStG.Gewinnermittlung
import AustrianLawLean.GewO.AusserHaus50
import AustrianLawLean.GewO.Feilbieten53
import AustrianLawLean.GewO.Bestellungen54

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
    ausuebung .freiesGewerbe {} false true = .darfAusueben := by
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
    **Antwort:** Nein. Einzelunternehmer sind nach § 189 Abs 1 Z 3 UGB erst rechnungslegungspflichtig,
    wenn sie mehr als 700 000 Euro Umsatzerlöse im Geschäftsjahr erzielen, und zwar erst nach zwei
    Jahren in Folge (ab dem zweitfolgenden Geschäftsjahr) oder schon im Folgejahr bei mindestens
    1 000 000 Euro. Bei 500 000 Euro Umsatz dürfen Sie die Einnahmen-Ausgaben-Rechnung nach § 4
    Abs 3 EStG verwenden, solange Sie nicht freiwillig Bücher führen. -/
theorem frage_bilanzieren :
    pflicht (fun _ => 50000000) 5 = false ∧
    pflicht (fun _ => 80000000) 5 = true ∧
    zulaessigFuer .sonstigerUnternehmer (pflicht (fun _ => 50000000) 5) false = true := by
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
    **Antwort:** Nein. Bäckereien dürfen die Waren, die sie nach ihrer Gewerbeberechtigung verkaufen, von Haus zu Haus anbieten (§ 53a GewO). Andere brauchen dafür eine Anmeldung oder eine Bewilligung der Gemeinde (§ 53 GewO). -/
theorem frage_brot_von_haus_zu_haus :
    darfAnbieten ⟨2026, 11, 2⟩ (.baeckerFleischerLebensmittel true) .andere = some true ∧
    darfAnbieten ⟨2026, 11, 2⟩ .keiner .andere = some false := by
  decide +kernel

open GewO.Bestellungen54 in
/-- **Frage:** Bei einer Werbefahrt in Österreich sollen Sie gleich eine Bestellung unterschreiben. Darf der Händler das verlangen?
    **Antwort:** Nein, dort darf er die Bestellung nicht annehmen (§ 59 GewO). Erlaubt wäre das etwa in seinem Geschäft oder auf einem Markt. Auch eine andere Person darf die ausgefüllten Bestellscheine nicht für ihn einsammeln. -/
theorem frage_werbefahrt_bestellung :
    entgegennahme ⟨2026, 11, 2⟩ .ware true .werbeveranstaltung = some .verboten ∧
    entgegennahme ⟨2026, 11, 2⟩ .ware true .messeOderMarkt = some .gestattet ∧
    bestellscheineDurchDritte ⟨2026, 11, 2⟩ true true = some .verboten := by
  decide +kernel

end AustrianLawLean.Fragen.Gewerbe
