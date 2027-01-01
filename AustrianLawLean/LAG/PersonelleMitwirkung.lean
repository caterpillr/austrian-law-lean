import AustrianLawLean.ArbVG.Informationsrechte91
import AustrianLawLean.ArbVG.Mitwirkung
import AustrianLawLean.ArbVG.SozialeMitwirkung94
import AustrianLawLean.ArbVG.Kuendigungsverfahren
import AustrianLawLean.LAG.Betriebsuebergang

/-!
# Landarbeitsgesetz 2021: Mitwirkung in personellen Angelegenheiten (§§ 346 bis 353 LAG)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, Landarbeitsgesetz 2021 (LAG, Gesetzesnummer `20011524`), CC BY 4.0. § 346 (`NOR40232965`), § 347 (`NOR40232966`), § 348 (`NOR40232967`), § 349 (`NOR40232968`), § 350 (`NOR40232969`), § 351 (`NOR40232970`), § 352 (`NOR40232971`), § 353 (`NOR40232972`).

Die Fristenunterbrechung 2020 (COVID-19) betrifft dieses Gesetz nicht, weil es erst seit 1. Juli 2021 gilt.

Zeitliche Geltung: seit 1. Juli 2021 (§ 430 Abs 1). Älteres Recht ist nicht modelliert.

Zitate:
* **§ 350 Satz 2:** „Die Verhängung von Disziplinarmaßnahmen im Einzelfall ist nur zulässig, wenn sie in einem Kollektivvertrag oder in einer Betriebsvereinbarung (§ 343 Abs. 1 Z 1) vorgesehen ist.“
* **§ 350 Satz 3:** „Diese bedarf, sofern darüber nicht eine mit Zustimmung des Betriebsrates eingerichtete Stelle entscheidet, der Zustimmung des Betriebsrates.“
* **§ 353 Abs 1:** „Verlangt die Arbeitnehmerin bzw. der Arbeitnehmer vor der Vereinbarung einer einvernehmlichen Auflösung des Arbeitsverhältnisses gegenüber der Betriebsinhaberin bzw. dem Betriebsinhaber nachweislich, sich mit dem Betriebsrat zu beraten, so kann innerhalb von zwei Arbeitstagen nach diesem Verlangen eine einvernehmliche Lösung rechtswirksam nicht vereinbart werden.“

## Rechtsprechung

RIS Justiz, „LAG §N“, abgerufen am 2027-01-01: keine Treffer für §§ 346 bis 353. VwGH und VfGH nicht abgefragt.

## Spannungen

* **Art:** Wortlaut. **Wortlaut:** „Diese bedarf … der Zustimmung des Betriebsrates“ (§ 350 Satz 3): ‚Diese‘ kann die Verhängung oder die zuletzt genannte Betriebsvereinbarung sein. § 102 ArbVG sagt „sie“. **Modell:** Ohne Zustimmung und ohne Stelle bleibt die Zulässigkeit `offen`.

## Annahmen

* Arbeitstage nach § 353 werden als Eingabe `istArbeitstag` angegeben (Vorbild § 106 ArbVG); das Gesetz sagt nicht, welcher Betriebskalender zählt. Die Fristen des § 353 Abs 2 laufen nach Ablauf der zwei Arbeitstage; für eine Erklärung an deren letztem Tag oder davor ist das Ergebnis `offen`. Fällt das Ende auf ein Wochenende oder einen Feiertag, verschiebt es sich auf den nächsten Werktag, am Karfreitag ist das offen.

## Vergleich mit dem ArbVG

Gleich (Wortlaut): § 346 mit § 98, § 347 Abs 1 bis 5 mit § 99, § 349 mit § 101, § 352 mit § 104, § 353 mit § 104a.
Abweichend: § 348 Abs 2 verlangt für Akkord-, Stück- und Gedinglöhne, die durch Kollektivvertrag nicht vereinbart werden können, nur Mitwirkung, nicht Zustimmung (§ 100 ArbVG kennt den Absatz nicht); § 350 „Diese“ statt „sie“ (§ 102 ArbVG);
§ 351 nennt Dienst- und Werkwohnungen, § 103 ArbVG nur Werkwohnungen.

## Nicht modelliert

* `@nicht-modelliert 20011524/p352/abs1/satz2: Vertraulichkeit während der Beratung, ohne eigenes Tatbestandsmerkmal`

* `@nicht-modelliert 20011524/p347/abs1: Vorschlagsrecht ohne Bedingung`
* `@nicht-modelliert 20011524/p347/abs5/satz4: Verweis auf §§ 334 bis 339, gerechnet in `LAG.Befugnisse``
* `@nicht-modelliert 20011524/p350/t1/satz1: allgemeiner Auftrag zur Mitwirkung`

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 346 bis 353 LAG (Einstellung, Versetzung, Disziplin, einvernehmliche Lösung) | `lag_versetzung_grenzen`, `lag_einvernehmlich_grenzen`

namespace AustrianLawLean.LAG.PersonelleMitwirkung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ArbVG.Mitwirkung (MwVersetzung MwEinstellung BeratungsZeitpunkt Zustimmung101)
open AustrianLawLean.ArbVG.Informationsrechte91 (EinstellungsAngabe Ueberlassung UeberlassungsPflicht)

/-- § 346: Rechtzeitig unterrichtet über künftigen Personalbedarf?
    @key 20011524/p346/t1 -/
def lag_personalplanungUnterrichtet (unterrichtet : Bool) (rechtzeitig : Wertung) : Wertung :=
  ArbVG.Informationsrechte91.personalplanungUnterrichtet unterrichtet rechtzeitig

/-- § 347 Abs 2: Ist die Information fällig? Zahl, Verwendung und Arbeitsplätze bekannt.
    @key 20011524/p347/abs2 -/
def lag_einstellungInformationFaellig (zahlBekannt verwendungBekannt arbeitsplaetzeBekannt : Bool) : Bool :=
  ArbVG.Informationsrechte91.einstellungInformationFaellig zahlBekannt verwendungBekannt arbeitsplaetzeBekannt

/-- § 347 Abs 3: Wann ist die besondere Beratung durchzuführen?
    @key 20011524/p347/abs3/satz1
    @key 20011524/p347/abs3/satz2
    @key 20011524/p347/abs3/satz3 -/
def lag_beratungBeiEinstellung (e : MwEinstellung) : BeratungsZeitpunkt := ArbVG.Mitwirkung.beratungBeiEinstellung e

/-- § 347 Abs 4: Welche Angaben fehlen in der Mitteilung nach der Einstellung?
    @key 20011524/p347/abs4/satz1
    @key 20011524/p347/abs4/satz2 -/
def lag_fehlendeAngaben (probezeitVereinbart befristet : Bool) (enthalten : List EinstellungsAngabe) : List EinstellungsAngabe :=
  ArbVG.Informationsrechte91.fehlendeAngaben probezeitVereinbart befristet enthalten

/-- § 347 Abs 5 Satz 1 bis 3: Welche Pflichten sind bei überlassenen Arbeitskräften noch offen?
    @key 20011524/p347/abs5/satz1
    @key 20011524/p347/abs5/satz2
    @key 20011524/p347/abs5/satz3 -/
def lag_offenBeiUeberlassung (u : Ueberlassung) : List UeberlassungsPflicht := ArbVG.Informationsrechte91.offenBeiUeberlassung u

/-- § 348 Abs 1: Einzelentgelt der Art des § 343 Abs 1 Z 4 ohne generelle Vereinbarkeit und ohne Einigung: Zustimmung nötig?
    @key 20011524/p348/abs1 -/
def lag_leistungsentgeltZustimmungNoetig (artNach343Z4 generellVereinbar einigungMitArbeitnehmer : Bool) : Bool :=
  ArbVG.SozialeMitwirkung94.leistungsentgeltZustimmungNoetig artNach343Z4 generellVereinbar einigungMitArbeitnehmer

/-- Mitwirkung bei Akkordlöhnen nach § 348 Abs 2. -/
inductive Mitwirkungsform where
  | keine
  | mitwirkung
  deriving DecidableEq, Repr

/-- § 348 Abs 2: Akkord-, Stück- und Gedinglöhne im Einzelfall, die durch Kollektivvertrag nicht vereinbart werden können, ohne Einigung: unter Mitwirkung festzusetzen.
    @key 20011524/p348/abs2 -/
def lag_akkordEinzelfall (kvKannVereinbaren einigungMitArbeitnehmer : Bool) : Mitwirkungsform :=
  if !kvKannVereinbaren && !einigungMitArbeitnehmer then .mitwirkung else .keine

/-- § 349 Satz 1 und 2: Dauernde Einreihung (ab 13 Wochen): mitteilen, auf Verlangen beraten.
    @key 20011524/p349/t1/satz1
    @key 20011524/p349/t1/satz2 -/
def lag_dauerndeEinreihung (v : MwVersetzung) : Bool := ArbVG.Mitwirkung.dauerndeEinreihung v

/-- § 349 Satz 3: Ist die Zustimmung nötig? Dauernde Einreihung mit Verschlechterung.
    @key 20011524/p349/t1/satz3 -/
def lag_versetzungZustimmungNoetig (v : MwVersetzung) : Wertung := ArbVG.Mitwirkung.zustimmungErforderlich101 v

/-- § 349 Satz 3 bis 5: Ist die Versetzung rechtswirksam?
    @key 20011524/p349/t1/satz4 -/
def lag_versetzungWirksam (v : MwVersetzung) (z : Zustimmung101) : Wertung := ArbVG.Mitwirkung.rechtswirksamNach101 v z

/-- § 349 Satz 5: Muss das Gericht zustimmen? `none`, wenn kein Gerichtsweg nötig ist.
    @key 20011524/p349/t1/satz5 -/
def lag_gerichtErsetzt (v : MwVersetzung) (betriebsratVerweigert : Bool) (sachlichGerechtfertigt : Wertung) : Option Wertung :=
  ArbVG.Informationsrechte91.gerichtErsetztZustimmung v betriebsratVerweigert sachlichGerechtfertigt

/-- § 350 Satz 2 und 3: Ist die Disziplinarmaßnahme zulässig? `sonstRechtmaessig`: Prüfung auf andere Gründe.
    @key 20011524/p350/t1/satz2
    @key 20011524/p350/t1/satz3 -/
def lag_disziplinar (vorgesehen eingerichteteStelle zustimmungBr : Bool) (sonstRechtmaessig : Wertung) : Wertung :=
  if !vorgesehen then .nein
  else if eingerichteteStelle || zustimmungBr then sonstRechtmaessig
  else Wertung.offen.und sonstRechtmaessig

/-- § 351: Dienst- oder Werkwohnung: (ehestmöglich mitteilen, auf Verlangen beraten).
    @key 20011524/p351/t1 -/
def lag_wohnungPflichten (vergabeBeabsichtigt verlangt : Bool) : Bool × Bool := ArbVG.SozialeMitwirkung94.werkwohnungPflichten vergabeBeabsichtigt verlangt

/-- § 352 Abs 2: Beförderung: Anhebung der Verwendung mit Höherreihung oder Entgelterhöhung.
    @key 20011524/p352/abs2 -/
def lag_befoerderung (anhebung hoeherreihung entgelterhoehung : Bool) : Bool := anhebung && (hoeherreihung || entgelterhoehung)

/-- § 352 Abs 1 Satz 1: Sind die Pflichten vor der Beförderung erfüllt? Ehestmöglich mitteilen, auf Verlangen beraten.
    @key 20011524/p352/abs1/satz1 -/
def lag_befoerderungPflichtErfuellt (befoerderung mitgeteilt : Bool) (ehestmoeglich : Wertung) (verlangt beraten : Bool) : Wertung :=
  if !befoerderung then .ja else (Wertung.ofBool (mitgeteilt && (!verlangt || beraten))).und ehestmoeglich

/-- Der `n`-te Arbeitstag nach `ab` (je Schritt höchstens 366 Kalendertage gesucht; eine andere Grenze ändert bei jedem Betriebskalender mit einem Arbeitstag im Jahr nichts). -/
def lag_arbeitstagNach (istArbeitstag : Datum → Bool) (ab : Datum) : Nat → Datum
  | 0 => ab
  | n + 1 => ArbVG.Kuendigungsverfahren.naechsterArbeitstag istArbeitstag (lag_arbeitstagNach istArbeitstag ab n) 366

/-- § 353 Abs 1: Ist die einvernehmliche Lösung am Tag `tag` gesperrt? Betriebsrat besteht, nachweisliches Verlangen, Sperre bis zum zweiten Arbeitstag danach.
    Am Tag des Verlangens selbst ist gesperrt (Lesart), davor nicht.
    @key 20011524/p353/abs1 -/
def lag_einvernehmlichGesperrt (istArbeitstag : Datum → Bool) (betriebsratBesteht verlangtNachweislich : Bool) (verlangen tag : Datum) : Bool :=
  betriebsratBesteht && verlangtNachweislich && Datum.le verlangen tag && Datum.le tag (lag_arbeitstagNach istArbeitstag verlangen 2)

/-- § 353 Abs 2 Satz 1: Schriftlich binnen einer Woche nach Ablauf der Frist? `sperrEnde`: letzter Tag der zwei Arbeitstage.
    @key 20011524/p353/abs2/satz1 -/
def lag_unwirksamkeitSchriftlichRechtzeitig (sperrEnde geltendGemacht : Datum) : Wertung :=
  Betriebsuebergang.abBis sperrEnde.folgetag (sperrEnde.plusTage 7) geltendGemacht

/-- § 353 Abs 2 Satz 2: Klage binnen drei Monaten nach Ablauf der Frist?
    @key 20011524/p353/abs2/satz2 -/
def lag_unwirksamkeitKlageRechtzeitig (sperrEnde klage : Datum) : Wertung :=
  Betriebsuebergang.abBis sperrEnde.folgetag (sperrEnde.plusMonate 3) klage

/-- Montag bis Freitag als Beispiel für den Betriebskalender. -/
def lag_montagBisFreitag (d : Datum) : Bool := d.wochentag < 5

/-! ## Sätze -/

/-- Ränder: Unterrichtung und Fälligkeit; Freitag zählt als Arbeitstag; der Tag des Verlangens ist schon gesperrt. -/
theorem lag_personal_raender :
    lag_personalplanungUnterrichtet true .ja = .ja ∧ lag_einstellungInformationFaellig true true true = true ∧
    lag_arbeitstagNach lag_montagBisFreitag ⟨2027, 6, 10⟩ 1 = ⟨2027, 6, 11⟩ ∧
    lag_einvernehmlichGesperrt lag_montagBisFreitag true true ⟨2027, 3, 5⟩ ⟨2027, 3, 5⟩ = true := by decide +kernel

/-- Dauernd erst ab 13 Wochen; Zustimmung nur bei Verschlechterung; Gericht muss bei sachlicher Rechtfertigung zustimmen. -/
theorem lag_versetzung_grenzen :
    lag_dauerndeEinreihung ⟨some 12, .ja⟩ = false ∧ lag_dauerndeEinreihung ⟨some 13, .ja⟩ = true ∧ lag_dauerndeEinreihung ⟨none, .nein⟩ = true ∧
    lag_versetzungZustimmungNoetig ⟨none, .nein⟩ = .nein ∧ lag_versetzungZustimmungNoetig ⟨some 13, .ja⟩ = .ja ∧
    lag_versetzungWirksam ⟨some 13, .ja⟩ .fehlt = .nein ∧ lag_versetzungWirksam ⟨some 13, .ja⟩ .erteiltVorVollzug = .ja ∧
    lag_gerichtErsetzt ⟨some 13, .ja⟩ true .ja = some .ja ∧ lag_gerichtErsetzt ⟨some 12, .ja⟩ true .ja = none := by decide

/-- Einstellung, Disziplin, Wohnung und Beförderung. -/
theorem lag_personal_faelle :
    lag_personalplanungUnterrichtet true .nein = .nein ∧ lag_einstellungInformationFaellig true true false = false ∧
    lag_beratungBeiEinstellung ⟨false, false, .nein⟩ = .vorDerEinstellung ∧
    lag_fehlendeAngaben true false [.verwendung, .einstufung, .lohnOderGehalt] = [.probezeit] ∧
    lag_offenBeiUeberlassung ⟨false, false, false, false, false, false, false⟩ = [.vorabInformation] ∧
    lag_leistungsentgeltZustimmungNoetig true false false = true ∧ lag_leistungsentgeltZustimmungNoetig true true false = false ∧
    lag_akkordEinzelfall false false = .mitwirkung ∧ lag_akkordEinzelfall true false = .keine ∧ lag_akkordEinzelfall false true = .keine ∧
    lag_disziplinar false true true .ja = .nein ∧ lag_disziplinar true false true .ja = .ja ∧ lag_disziplinar true true false .ja = .ja ∧
    lag_disziplinar true false false .ja = .offen ∧ lag_disziplinar true false false .nein = .nein ∧
    lag_wohnungPflichten true false = (true, false) ∧ lag_befoerderung true false true = true ∧
    lag_befoerderung true false false = false ∧ lag_befoerderung false true true = false ∧
    lag_befoerderungPflichtErfuellt true true .ja false false = .ja ∧ lag_befoerderungPflichtErfuellt true true .ja true false = .nein ∧
    lag_befoerderungPflichtErfuellt true true .offen true true = .offen ∧ lag_befoerderungPflichtErfuellt true false .ja false false = .nein ∧
    lag_befoerderungPflichtErfuellt false false .nein false false = .ja := by decide

/-- Sperre von zwei Arbeitstagen; schriftlich eine Woche, Klage drei Monate nach Ablauf. Verlangen am Freitag, 5. März 2027. -/
theorem lag_einvernehmlich_grenzen :
    lag_arbeitstagNach lag_montagBisFreitag ⟨2027, 3, 5⟩ 2 = ⟨2027, 3, 9⟩ ∧
    lag_einvernehmlichGesperrt lag_montagBisFreitag true true ⟨2027, 3, 5⟩ ⟨2027, 3, 9⟩ = true ∧
    lag_einvernehmlichGesperrt lag_montagBisFreitag true true ⟨2027, 3, 5⟩ ⟨2027, 3, 10⟩ = false ∧
    lag_einvernehmlichGesperrt lag_montagBisFreitag true true ⟨2027, 3, 5⟩ ⟨2027, 3, 4⟩ = false ∧
    lag_einvernehmlichGesperrt lag_montagBisFreitag false true ⟨2027, 3, 5⟩ ⟨2027, 3, 8⟩ = false ∧
    lag_unwirksamkeitSchriftlichRechtzeitig ⟨2027, 3, 9⟩ ⟨2027, 3, 16⟩ = .ja ∧
    lag_unwirksamkeitSchriftlichRechtzeitig ⟨2027, 3, 9⟩ ⟨2027, 3, 17⟩ = .nein ∧
    lag_unwirksamkeitSchriftlichRechtzeitig ⟨2027, 3, 9⟩ ⟨2027, 3, 9⟩ = .offen ∧ lag_unwirksamkeitSchriftlichRechtzeitig ⟨2027, 3, 9⟩ ⟨2027, 3, 10⟩ = .ja ∧
    lag_unwirksamkeitKlageRechtzeitig ⟨2027, 3, 9⟩ ⟨2027, 6, 9⟩ = .ja ∧
    lag_unwirksamkeitKlageRechtzeitig ⟨2027, 3, 9⟩ ⟨2027, 6, 10⟩ = .nein ∧
    lag_unwirksamkeitKlageRechtzeitig ⟨2027, 3, 9⟩ ⟨2027, 3, 9⟩ = .offen ∧ lag_unwirksamkeitKlageRechtzeitig ⟨2027, 3, 9⟩ ⟨2027, 3, 10⟩ = .ja := by decide +kernel

end AustrianLawLean.LAG.PersonelleMitwirkung
