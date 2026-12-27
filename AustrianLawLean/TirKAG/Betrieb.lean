import AustrianLawLean.Krankenanstalten.Anstaltsart
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.DatumZurueck
import AustrianLawLean.SKAG.Gebuehren
import AustrianLawLean.Grundlagen.Wertung

/-!
# Tiroler Krankenanstaltengesetz: Änderungen, Haftpflichtversicherung, Sperre, Zurücknahme, Auflassung, Strafen (§§ 5, 6a, 8, 9, 28, 59, 64 Tir KAG)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 26. Dezember 2026 (Gesetzesnummer 20000190): § 5 (`LTI40051391`, seit 7. September 2024), § 6a
(`LTI40031163`, seit 20. April 2011), § 8 (`LTI40043585`), § 9 (`LTI40040423`, seit 17. Jänner 2018), § 28 (`LTI40043604`), § 59
(`LTI40043632`), § 64 (`LTI40052273`, seit 10. Mai 2025). Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

* **§ 5 Abs 4:** „Die Landesregierung hat das angezeigte Vorhaben binnen sechs Wochen nach dem Einlangen der Anzeige zu untersagen“
* **§ 6a Abs 2:** „Die Mindestversicherungssumme hat für jeden Versicherungsfall 2.000.000,– Euro zu betragen. Die
  Haftungshöchstgrenze darf pro einjähriger Versicherungsperiode das Fünffache der Mindestversicherungssumme nicht unterschreiten.
  Der Ausschluss oder eine zeitliche Begrenzung der Nachhaftung des Versicherers ist nicht zulässig.“
* **§ 8 Abs 2:** „Die Sperre ist ohne vorhergehende Androhung anzuordnen, wenn eine unmittelbare Gefahr für das Leben oder die
  Gesundheit von Menschen oder für die Sicherheit von Sachen besteht.“
* **§ 59 lit f:** „Private Krankenanstalten haben eine freiwillige Betriebsunterbrechung einen Monat und ihre Auflassung drei Monate
  vorher der Landesregierung anzuzeigen.“
* **§ 64 Abs 1:** „ist von der Bezirksverwaltungsbehörde mit einer Geldstrafe bis zu 21.800 Euro zu bestrafen.“
* **§ 64 Abs 2:** „ist von der Bezirksverwaltungsbehörde mit einer Geldstrafe bis zu 3.630 Euro zu bestrafen.“

## Geltungsbeginn

§ 5, § 8, § 28 und § 59 rechnen ab dem 1. Jänner 2020, § 6a seit dem 20. April 2011, § 9 seit dem 17. Jänner 2018, § 64 ab dem
1. Jänner 2020; davor `offen` bzw. `none`. § 64 Abs 2 enthielt bis 9. Mai 2025 (`LTI40043637`) eine weitere Übertretung (lit e:
‚gegen die genehmigte Anstaltsordnung gröblich verstößt‘), die seit 10. Mai 2025 fehlt. § 5 hatte vor dem 7. September 2024 eine
andere Fassung, die nicht gelesen ist; die Fristregel des Abs 4 rechnet darum erst ab diesem Tag.

## Rechtsprechung

Abgefragt am 26. Dezember 2026 (Suche in den Entscheidungstexten) ‚Tiroler Krankenanstaltengesetz § 64 Geldstrafe‘ (LVwG, 1 Treffer:
Anstaltsordnung und §§ 10, 16, nicht zu den hier modellierten Regeln). Ein Stand der Suche, kein Beweis, dass es keine gibt.

## Befunde

* **Anstaltsordnung:** Seit 10. Mai 2025 ist der grobe Verstoß gegen die genehmigte Anstaltsordnung keine Übertretung des § 64 mehr,
  wegen § 1 Abs 2 VStG (günstigeres Recht zur Zeit der Entscheidung) auch für frühere, noch nicht entschiedene Taten (`strafe_faelle_tir`).
* **Fünffache Jahresgrenze:** Aus Abs 2 folgt eine Mindestjahresgrenze von 10 Millionen Euro bei der Mindestsumme je Fall
  (`jahresgrenze_bei_mindestsumme`).

**Annahmen (Lesarten):** (1) Die sechs Wochen des § 5 Abs 4 sind 42 Tage nach dem Einlangen; zwischen einem freien 42. Tag und
dem verschobenen Tag ist das Ergebnis `offen` (`untersagungRechtzeitig`). (2) ‚Vorher‘ in § 59 lit f: Die Anzeige liegt spätestens
einen bzw. drei Monate vor dem Beginn (gleicher Tag des Monats genügt, fehlt er, der Monatsletzte,
`monateZurueck`, § 902 Abs 2 ABGB analog); ob ein freier letzter Anzeigetag
auf den nächsten Werktag rückt, bleibt `offen`.

**Krisenverordnungen (§ 64c, seit 18. April 2020):** Die Landesregierung kann in einer Krisensituation durch Verordnung für höchstens
sechs Monate Ausnahmen unter anderem von den §§ 5, 6a, 8, 9 und 38 vorsehen. Solche Verordnungen sind nicht gelesen; die Funktionen
setzen voraus, dass keine gilt.

## Nicht modelliert

Militärische Krankenanstalten (§ 61b: Hauptstücke A bis C gelten sinngemäß mit Maßgaben, unter anderem zu erster Hilfe, zur Anzeige
von Unterbrechung und Auflassung und zur Strafe). § 61b Abs 1 lit i verweist für die Verschwiegenheit nach § 14 auf ‚§ 64 Abs. 2
lit. f‘; seit dem Entfall der früheren lit e (10. Mai 2025) steht § 14 in lit e, lit f betrifft § 15.

Errichtungs- und Betriebsbewilligungen und ihre Voraussetzungen (§§ 3 bis 4c, die Bedarfsprüfung), Verpachtung (§ 6), Sperre nach
§ 8 Abs 3, das Verwaltungsstrafverfahren (Verschulden, VStG §§ 16, 19, 31).

@nicht-modelliert 20000190/p5/abs1: Bewilligungspflicht wesentlicher Änderungen; der Begriff ist Eingabe.
@nicht-modelliert 20000190/p5/abs2: Fälle der wesentlichen Änderung, auslegungsbedürftig (‚größeren Umfangs‘).
@nicht-modelliert 20000190/p5/abs3: Verweis auf das Bewilligungsverfahren.
@nicht-modelliert 20000190/p5/abs5: Anzeige von Betreuungsplätzen.
@nicht-modelliert 20000190/p6a/abs3: Direktklage gegen den Versicherer (Anspruchsnorm ohne Zahl).
@nicht-modelliert 20000190/p6a/abs4: Meldepflicht der Versicherer.
@nicht-modelliert 20000190/p8/abs3: Vorkehrungen für die Patienten.
@nicht-modelliert 20000190/p9/abs5: angemessene Frist zum Wirksamwerden.
@nicht-modelliert 20000190/p28/abs1: Pflicht zum ununterbrochenen Betrieb, ohne Zahl und Ausnahme.
@nicht-modelliert 20000190/p64/abs3: Ausfertigung an die Landesregierung.
-/

-- Modultabelle: §§ 5, 6a, 8, 9, 28, 59 und 64 Tir KAG (Änderung, Versicherung, Sperre, Zurücknahme, Auflassung, Strafen) | `strafe_faelle_tir`, `untersagung_grenze_tirkag`

namespace AustrianLawLean.TirKAG.Betrieb

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Krankenanstalten
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.Grundlagen.DatumZurueck (monateZurueck)
open AustrianLawLean.SKAG.Gebuehren (handlungRechtzeitig)

/-- Ab diesem Tag rechnen die Funktionen ohne eigenes Datum. -/
def stichtagAb : Datum := ⟨2020, 1, 1⟩

/-! ## Anzeige räumlicher Änderungen (§ 5 Abs 4) -/

/-- § 5 Abs 4: Ob die Untersagung am Tag `tag` noch binnen sechs Wochen (42 Tage) nach dem Einlangen der Anzeige liegt. Fällt der
42. Tag auf einen freien Tag, ist die Zeit bis zum verschobenen Tag `offen` (§ 5 ordnet keine Regel an). `offen` auch bei Einlangen vor
dem 7. September 2024 und bei einem Tag vor dem Einlangen.
@key 20000190/p5/abs4 -/
def untersagungRechtzeitig (einlangen tag : Datum) (k : Fristkalender) : Wertung :=
  if Datum.lt einlangen ⟨2024, 9, 7⟩ || Datum.lt tag einlangen then .offen else handlungRechtzeitig (Datum.plusTage einlangen 42) tag none k

theorem untersagung_grenze_tirkag :
    untersagungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 4, 13⟩ kalender2026 = .ja ∧
      untersagungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 4, 14⟩ kalender2026 = .nein ∧
      untersagungRechtzeitig ⟨2026, 2, 28⟩ ⟨2026, 4, 13⟩ kalender2026 = .offen ∧
      untersagungRechtzeitig ⟨2024, 9, 6⟩ ⟨2024, 9, 9⟩ kalender2026 = .offen ∧
      untersagungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 1⟩ kalender2026 = .offen := by
  decide +kernel

/-! ## Haftpflichtversicherung (§ 6a) -/

/-- § 6a Abs 1: Ob eine Versicherungspflicht besteht. `oeffentlicherTraeger`: betrieben von einer Gebietskörperschaft, sonstigen
Körperschaft öffentlichen Rechts oder einer juristischen Person in deren Eigentum.
@key 20000190/p6a/abs1 -/
def versicherungspflicht (stichtag : Datum) (oeffentlicherTraeger : Bool) : Wertung :=
  if Datum.lt stichtag ⟨2011, 4, 20⟩ then .offen else .ofBool (!oeffentlicherTraeger)

/-- § 6a Abs 1 und 2: Ob ein Vertrag genügt: bei einem zum Geschäftsbetrieb in Österreich berechtigten Versicherer, je Fall mindestens 2 000 000 Euro, je Jahr mindestens das Fünffache dieser Mindestsumme, die
Nachhaftung weder ausgeschlossen noch zeitlich begrenzt. Beträge in Euro. `none`: vor dem 20. April 2011.
@key 20000190/p6a/abs2 -/
def versicherungGenuegt (stichtag : Datum) (versichererBerechtigt : Bool) (jeFall jeJahr : Nat) (nachhaftungBeschraenkt : Bool) : Option Bool :=
  if Datum.lt stichtag ⟨2011, 4, 20⟩ then none
  else some (versichererBerechtigt && decide (2000000 ≤ jeFall) && decide (10000000 ≤ jeJahr) && !nachhaftungBeschraenkt)

/-- Bei der Mindestsumme je Fall genügt genau die Jahresgrenze von 10 Millionen Euro. -/
theorem jahresgrenze_bei_mindestsumme (jeJahr : Nat) :
    versicherungGenuegt ⟨2026, 1, 7⟩ true 2000000 jeJahr false = some (decide (10000000 ≤ jeJahr)) := by
  have h : Datum.lt ⟨2026, 1, 7⟩ ⟨2011, 4, 20⟩ = false := by decide +kernel
  simp [versicherungGenuegt, h]

theorem versicherung_faelle :
    versicherungspflicht ⟨2026, 1, 7⟩ false = .ja ∧ versicherungspflicht ⟨2026, 1, 7⟩ true = .nein ∧
      versicherungspflicht ⟨2011, 4, 19⟩ false = .offen ∧ versicherungGenuegt ⟨2026, 1, 7⟩ true 2000000 10000000 false = some true ∧
      versicherungGenuegt ⟨2026, 1, 7⟩ true 1999999 10000000 false = some false ∧
      versicherungGenuegt ⟨2026, 1, 7⟩ true 2000000 9999999 false = some false ∧
      versicherungGenuegt ⟨2026, 1, 7⟩ true 2000000 10000000 true = some false ∧ versicherungGenuegt ⟨2011, 4, 19⟩ true 5000000 50000000 false = none := by
  decide +kernel

example : versicherungGenuegt ⟨2026, 1, 7⟩ true 2000000 10000000 false = some true := by
  rw [jahresgrenze_bei_mindestsumme]; decide

/-! ## Sperre (§ 8) -/

/-- Grund der Sperre nach § 8 Abs 1 (lit a bis c). -/
inductive Sperrgrund where
  | ohneBetriebsbewilligung
  | voraussetzungenFehlen
  | betriebsvorschriftenVerletzt
  | keiner
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung nach § 8 Abs 1 und 2. -/
inductive Sperre where
  | sofortOhneAndrohung
  | nachAndrohungMitFrist
  | keinGrund
  | offen
  deriving DecidableEq, Repr

/-- § 8 Abs 1 und 2: Ohne Betriebsbewilligung (lit a) ist die Sperre anzuordnen; für lit a sagt Abs 2 nichts von einer Androhung.
Bei lit b und c ist die Sperre vorher anzudrohen, außer bei unmittelbarer Gefahr. Hat ein Grund nach lit b oder c zugleich
unmittelbare Gefahr, wird sofort gesperrt.
@key 20000190/p8/abs1
@key 20000190/p8/abs2 -/
def sperre (stichtag : Datum) (grund : Sperrgrund) (unmittelbareGefahr : Wertung) : Sperre :=
  if Datum.lt stichtag stichtagAb then .offen
  else match grund with
    | .keiner => .keinGrund
    | .ohneBetriebsbewilligung => .sofortOhneAndrohung
    | _ => match unmittelbareGefahr with
      | .ja => .sofortOhneAndrohung
      | .nein => .nachAndrohungMitFrist
      | .offen => .offen

/-- § 8 Abs 4: Die Sperre ist aufzuheben, wenn die Gründe weggefallen sind.
@key 20000190/p8/abs4 -/
def sperreAufzuheben (stichtag : Datum) (gruendeWeggefallen : Bool) : Wertung :=
  if Datum.lt stichtag stichtagAb then .offen else .ofBool gruendeWeggefallen

theorem sperre_faelle :
    sperre ⟨2026, 1, 7⟩ .ohneBetriebsbewilligung .nein = .sofortOhneAndrohung ∧
      sperre ⟨2026, 1, 7⟩ .voraussetzungenFehlen .ja = .sofortOhneAndrohung ∧
      sperre ⟨2026, 1, 7⟩ .voraussetzungenFehlen .nein = .nachAndrohungMitFrist ∧
      sperre ⟨2026, 1, 7⟩ .betriebsvorschriftenVerletzt .offen = .offen ∧ sperre ⟨2026, 1, 7⟩ .keiner .ja = .keinGrund ∧
      sperre ⟨2019, 1, 7⟩ .ohneBetriebsbewilligung .ja = .offen ∧ sperreAufzuheben ⟨2026, 1, 7⟩ true = .ja ∧
      sperreAufzuheben ⟨2026, 1, 7⟩ false = .nein ∧ sperreAufzuheben ⟨2019, 1, 7⟩ true = .offen := by
  decide +kernel

/-! ## Zurücknahme der Betriebsbewilligung (§ 9 Abs 2 und 3) -/

/-- Ergebnis: muss zurückgenommen (oder abgeändert), kann zurückgenommen werden, § 9 Abs 2 und 3 geben keinen Grund, offen. -/
inductive Ruecknahme where
  | muss
  | kann
  | keinGrund
  | offen
  deriving DecidableEq, Repr

/-- Sachverhalt für § 9 Abs 2 und 3. -/
structure Bewilligungslage where
  /-- lit a: eine vorgeschriebene Voraussetzung ist weggefallen. -/
  voraussetzungWeggefallen : Bool
  /-- lit b: ein ursprünglich bestandener, fortdauernder Mangel ist nachträglich hervorgekommen und nicht binnen der Frist behoben. -/
  mangelNichtBehoben : Bool
  /-- lit c: Betrieb vorschriftswidrig unterbrochen oder Anstalt aufgelassen. -/
  unterbrochenOderAufgelassen : Bool
  /-- Abs 3: sonstige schwerwiegende Mängel, trotz Aufforderung nicht fristgerecht behoben. -/
  schwererMangelNichtBehoben : Bool
  /-- Abs 3: wiederholte Bestrafung wegen § 21 (unsachliche oder unwahre Information). -/
  wiederholtBestraft21 : Bool

/-- § 9 Abs 2 (muss) und Abs 3 (kann). `none`-artig `offen`: vor dem 17. Jänner 2018.
@key 20000190/p9/abs2
@key 20000190/p9/abs3 -/
def ruecknahme (stichtag : Datum) (l : Bewilligungslage) : Ruecknahme :=
  if Datum.lt stichtag ⟨2018, 1, 17⟩ then .offen
  else if l.voraussetzungWeggefallen || l.mangelNichtBehoben || l.unterbrochenOderAufgelassen then .muss
  else if l.schwererMangelNichtBehoben || l.wiederholtBestraft21 then .kann
  else .keinGrund

theorem ruecknahme_faelle_tir :
    ruecknahme ⟨2026, 1, 7⟩ ⟨true, false, false, false, false⟩ = .muss ∧ ruecknahme ⟨2026, 1, 7⟩ ⟨false, true, false, false, false⟩ = .muss ∧
      ruecknahme ⟨2026, 1, 7⟩ ⟨false, false, true, false, false⟩ = .muss ∧ ruecknahme ⟨2026, 1, 7⟩ ⟨false, false, false, true, false⟩ = .kann ∧
      ruecknahme ⟨2026, 1, 7⟩ ⟨false, false, false, false, true⟩ = .kann ∧ ruecknahme ⟨2026, 1, 7⟩ ⟨false, false, false, false, false⟩ = .keinGrund ∧
      ruecknahme ⟨2018, 1, 16⟩ ⟨true, true, true, true, true⟩ = .offen := by
  decide +kernel

/-- § 9 Abs 1 und 4: Die Errichtungsbewilligung ist abzuändern oder zurückzunehmen, wenn eine Voraussetzung weggefallen ist, ein
ursprünglich bestandener, fortdauernder Mangel hervorkommt oder (`fondsPlanwidrig`) das Leistungsangebot oder die Großgeräte einer
Fondskrankenanstalt dem Krankenanstaltenplan oder der Verordnung nach § 62a Abs 2 widersprechen.
@key 20000190/p9/abs1
@key 20000190/p9/abs4 -/
def errichtungZurueckzunehmen (stichtag : Datum) (voraussetzungWeggefallen urspruenglicherMangel fondsPlanwidrig : Bool) : Wertung :=
  if Datum.lt stichtag ⟨2018, 1, 17⟩ then .offen else .ofBool (voraussetzungWeggefallen || urspruenglicherMangel || fondsPlanwidrig)

theorem errichtung_faelle_tir :
    errichtungZurueckzunehmen ⟨2026, 1, 7⟩ true false false = .ja ∧ errichtungZurueckzunehmen ⟨2026, 1, 7⟩ false true false = .ja ∧
      errichtungZurueckzunehmen ⟨2026, 1, 7⟩ false false true = .ja ∧
      errichtungZurueckzunehmen ⟨2026, 1, 7⟩ false false false = .nein ∧
      errichtungZurueckzunehmen ⟨2018, 1, 16⟩ true true true = .offen := by
  decide +kernel

/-! ## Unterbrechung und Auflassung (§§ 28, 59 lit f) -/

/-- Art des Vorgangs. -/
inductive Vorgang where
  /-- Betriebsunterbrechung; `freiwillig`: aus eigenem Entschluss. § 28 Abs 2 und § 59 lit f nennen nur die freiwillige; eine erzwungene
  (etwa nach einem Brand) erfassen sie nicht. -/
  | unterbrechung (freiwillig : Bool)
  | auflassung
  /-- Verzicht auf das Öffentlichkeitsrecht. -/
  | verzichtOeffentlichkeitsrecht
  deriving DecidableEq, Repr

/-- § 28 Abs 2 (Abs 1: der Betrieb ist sonst ununterbrochen aufrechtzuerhalten): Ob eine öffentliche Anstalt für den Vorgang die Genehmigung der Landesregierung braucht. `wirtschaftsaufsicht`: die
Anstalt unterliegt der Wirtschaftsaufsicht nach § 17 (nach § 17 Abs 4 gelten dessen Abs 1 und 2 für bestimmte Anstalten nicht; das ist
Teil der Eingabe). `offen`, wo Abs 2 nichts sagt (private Anstalten: nur § 59 lit f; erzwungene Unterbrechung: Abs 2 nennt nur die
freiwillige).
@key 20000190/p28/abs2 -/
def genehmigungNoetig (stichtag : Datum) (art : Anstaltsart) (v : Vorgang) (wirtschaftsaufsicht : Bool) : Wertung :=
  if Datum.lt stichtag stichtagAb || art != .oeffentlich then .offen
  else match v with
    | .verzichtOeffentlichkeitsrecht => .ja
    | .unterbrechung false => .offen
    | _ => if wirtschaftsaufsicht then .ja else .offen

/-- § 28 Abs 2 Satz 2: Die Genehmigung ist zu erteilen, wenn die Sicherstellung der Krankenhausbehandlung nicht gefährdet wird. Der Satz nennt nur den
Verzicht; für Unterbrechung und Auflassung gibt er keinen Maßstab: `offen`.
@key 20000190/p28/abs2/satz2 -/
def genehmigungZuErteilen (stichtag : Datum) (v : Vorgang) (versorgungGefaehrdet : Wertung) : Wertung :=
  if Datum.lt stichtag stichtagAb || v != .verzichtOeffentlichkeitsrecht then .offen
  else match versorgungGefaehrdet with
    | .nein => .ja
    | _ => .offen

theorem genehmigung_faelle_tir :
    genehmigungNoetig ⟨2026, 1, 7⟩ .oeffentlich .verzichtOeffentlichkeitsrecht false = .ja ∧
      genehmigungNoetig ⟨2026, 1, 7⟩ .oeffentlich .auflassung true = .ja ∧
      genehmigungNoetig ⟨2026, 1, 7⟩ .oeffentlich .auflassung false = .offen ∧
      genehmigungNoetig ⟨2026, 1, 7⟩ .privat .auflassung true = .offen ∧
      genehmigungZuErteilen ⟨2026, 1, 7⟩ .verzichtOeffentlichkeitsrecht .nein = .ja ∧ genehmigungZuErteilen ⟨2026, 1, 7⟩ .verzichtOeffentlichkeitsrecht .ja = .offen ∧
      genehmigungZuErteilen ⟨2019, 1, 7⟩ .verzichtOeffentlichkeitsrecht .nein = .offen := by
  decide +kernel

/-- § 59 lit f: Ob eine private Anstalt (auch eine gemeinnützige) rechtzeitig angezeigt hat: die freiwillige Unterbrechung einen, die Auflassung drei
Monate vorher. `offen` für öffentliche Anstalten, für Vorgänge, die lit f nicht nennt (darunter die erzwungene Unterbrechung), und vor
dem 1. Jänner 2020.
Liegt die Anzeige nur dann rechtzeitig, wenn ein vorausgehender freier Tag als letzter Anzeigetag auf den nächsten
Werktag verschoben wird, ist das Ergebnis `offen` (Rückwärtsfrist, keine Regel im Gesetz).
@key 20000190/p59/litf -/
def anzeigeRechtzeitig (art : Anstaltsart) (v : Vorgang) (anzeige beginn : Datum) (k : Fristkalender) : Wertung :=
  let pruefe (n : Nat) : Wertung :=
    let letzter := monateZurueck beginn n
    if Datum.le anzeige letzter then .ja
    else if handlungRechtzeitig letzter anzeige none k == .offen then .offen
    else .nein
  if Datum.lt anzeige stichtagAb || art == .oeffentlich then .offen
  else match v with
    | .unterbrechung true => pruefe 1
    | .unterbrechung false => .offen
    | .auflassung => pruefe 3
    | .verzichtOeffentlichkeitsrecht => .offen

theorem anzeige_privat_grenze :
    anzeigeRechtzeitig .privat (.unterbrechung true) ⟨2026, 3, 2⟩ ⟨2026, 4, 2⟩ kalender2026 = .ja ∧
      anzeigeRechtzeitig .privat (.unterbrechung true) ⟨2026, 3, 3⟩ ⟨2026, 4, 2⟩ kalender2026 = .nein ∧
      anzeigeRechtzeitig .privat .auflassung ⟨2026, 3, 2⟩ ⟨2026, 6, 2⟩ kalender2026 = .ja ∧
      anzeigeRechtzeitig .privat .auflassung ⟨2026, 3, 2⟩ ⟨2026, 6, 1⟩ kalender2026 = .offen ∧
      anzeigeRechtzeitig .privat .auflassung ⟨2026, 3, 3⟩ ⟨2026, 6, 2⟩ kalender2026 = .nein ∧
      anzeigeRechtzeitig .privatGemeinnuetzig .auflassung ⟨2026, 3, 2⟩ ⟨2026, 6, 2⟩ kalender2026 = .ja ∧
      anzeigeRechtzeitig .privatGemeinnuetzig .auflassung ⟨2026, 3, 3⟩ ⟨2026, 6, 2⟩ kalender2026 = .nein ∧
      anzeigeRechtzeitig .privat .verzichtOeffentlichkeitsrecht ⟨2026, 3, 2⟩ ⟨2027, 3, 2⟩ kalender2026 = .offen ∧
      anzeigeRechtzeitig .oeffentlich .auflassung ⟨2026, 3, 2⟩ ⟨2026, 6, 2⟩ kalender2026 = .offen := by
  decide +kernel

/-- Eine durch einen Brand erzwungene Unterbrechung fällt weder unter die Anzeigepflicht noch unter die Genehmigung: offen; eine
freiwillige, erst zum Beginn angezeigte ist verspätet. -/
theorem unterbrechung_erzwungen :
    anzeigeRechtzeitig .privat (.unterbrechung false) ⟨2026, 4, 2⟩ ⟨2026, 4, 2⟩ kalender2026 = .offen ∧
      anzeigeRechtzeitig .privat (.unterbrechung true) ⟨2026, 4, 2⟩ ⟨2026, 4, 2⟩ kalender2026 = .nein ∧
      genehmigungNoetig ⟨2026, 1, 7⟩ .oeffentlich (.unterbrechung false) true = .offen ∧
      genehmigungNoetig ⟨2026, 1, 7⟩ .oeffentlich (.unterbrechung true) true = .ja := by
  decide +kernel

/-! ## Strafen (§ 64) -/

/-- Die Übertretungen des § 64. Die Fälle mit Abs 2 werden zu Abs 1 lit e, wenn sie wiederholt oder gefährdend begangen werden. -/
inductive Tat where
  /-- Abs 1 lit a: ohne Bewilligung errichten oder betreiben. -/
  | ohneBewilligung
  /-- Abs 1 lit b: bewilligungspflichtige Änderung ohne Bewilligung. -/
  | aenderungOhneBewilligung
  /-- Abs 1 lit c: Verpachtung oder Übertragung ohne Bewilligung. -/
  | verpachtungOhneBewilligung
  /-- Abs 1 lit d: biomedizinische Forschung ohne Befassung der Ethikkommission. -/
  | forschungOhneEthikkommission
  /-- Abs 2: Änderung nicht rechtzeitig angezeigt, Bezeichnung ohne Bewilligung geändert, Anstaltsordnung entgegen § 10 Abs 4
  geändert, Pflichten nach § 9b Abs 6 oder § 10 Abs 5, § 15, § 28 oder § 38 Abs 5 verletzt, Verbot nach § 21. -/
  | abs2Pflichtverletzung
  /-- Abs 2: Verstoß gegen die Verschwiegenheit nach § 14. -/
  | verschwiegenheit
  /-- Abs 2: wiederholter Verstoß gegen § 17 Abs 2 lit a oder die Buchführungsvorschriften nach Abs 3. -/
  | buchfuehrungWiederholt
  /-- grober Verstoß gegen die genehmigte Anstaltsordnung (Abs 2 lit e in der Fassung bis 9. Mai 2025). -/
  | anstaltsordnungGrob
  deriving DecidableEq, Repr

/-- Ob die Tat in Abs 2 steht. `none`: in der Fassung am `tatzeit` kein Tatbestand. -/
def istAbs2 (tatzeit : Datum) : Tat → Option Bool
  | .ohneBewilligung | .aenderungOhneBewilligung | .verpachtungOhneBewilligung | .forschungOhneEthikkommission => some false
  | .anstaltsordnungGrob => if Datum.lt tatzeit ⟨2025, 5, 10⟩ then some true else none
  | _ => some true

/-- Ergebnis der Strafdrohung. -/
inductive Strafe where
  /-- Geldstrafe bis zu diesem Betrag in Euro. -/
  | hoechstens (euro : Nat)
  /-- Die Tat ist nicht (mehr) nach § 64 strafbar. -/
  | keinTatbestand
  /-- Die Fassung zur Tatzeit ist nicht gelesen, oder die Daten sind unmöglich (Entscheidung vor der Tat). -/
  | nichtModelliert
  deriving DecidableEq, Repr

/-- § 64 Abs 1 und 2 mit § 1 Abs 2 VStG: Höchststrafe für eine Tat am `tatzeit`, über die am `entscheidung` entschieden wird.
`qualifiziert`: wiederholt oder mit erheblicher Gefährdung oder Schädigung begangen (Abs 1 lit e, nur für Abs-2-Taten). Ist der
Tatbestand zur Zeit der Entscheidung entfallen, ist das geltende Recht günstiger (§ 1 Abs 2 VStG): kein Tatbestand.
`nichtModelliert`: Tatzeit vor dem 1. Jänner 2020.
@key 20000190/p64/abs1
@key 20000190/p64/abs2 -/
def hoechststrafe (tatzeit entscheidung : Datum) (tat : Tat) (qualifiziert : Bool) : Strafe :=
  if Datum.lt tatzeit stichtagAb || Datum.lt entscheidung tatzeit then .nichtModelliert
  else match istAbs2 tatzeit tat, istAbs2 entscheidung tat with
    | none, _ | _, none => .keinTatbestand
    | some false, _ => .hoechstens 21800
    | some true, _ => if qualifiziert then .hoechstens 21800 else .hoechstens 3630

/-- Ausgewiesen (entfaltet nur die Definition): Wird seit dem 10. Mai 2025 entschieden, ist der grobe Verstoß gegen die
Anstaltsordnung nicht strafbar, auch wenn die Tat früher begangen wurde. -/
theorem anstaltsordnung_seit_2025_kein_tatbestand (t e : Datum) (q : Bool) (h : Datum.lt e ⟨2025, 5, 10⟩ = false)
    (ht : (Datum.lt t stichtagAb || Datum.lt e t) = false) :
    hoechststrafe t e .anstaltsordnungGrob q = .keinTatbestand := by
  cases hz : Datum.lt t ⟨2025, 5, 10⟩ <;> simp [hoechststrafe, istAbs2, h, ht, hz]

theorem strafe_faelle_tir :
    hoechststrafe ⟨2026, 1, 7⟩ ⟨2026, 3, 2⟩ .ohneBewilligung false = .hoechstens 21800 ∧
      hoechststrafe ⟨2026, 1, 7⟩ ⟨2026, 3, 2⟩ .verschwiegenheit false = .hoechstens 3630 ∧
      hoechststrafe ⟨2026, 1, 7⟩ ⟨2026, 3, 2⟩ .verschwiegenheit true = .hoechstens 21800 ∧
      hoechststrafe ⟨2025, 5, 9⟩ ⟨2025, 5, 9⟩ .anstaltsordnungGrob false = .hoechstens 3630 ∧
      hoechststrafe ⟨2025, 5, 9⟩ ⟨2025, 5, 10⟩ .anstaltsordnungGrob false = .keinTatbestand ∧
      hoechststrafe ⟨2025, 5, 10⟩ ⟨2025, 6, 2⟩ .anstaltsordnungGrob false = .keinTatbestand ∧
      hoechststrafe ⟨2019, 1, 7⟩ ⟨2020, 3, 2⟩ .ohneBewilligung false = .nichtModelliert ∧
      hoechststrafe ⟨2026, 3, 2⟩ ⟨2026, 1, 7⟩ .ohneBewilligung false = .nichtModelliert := by
  decide +kernel

example : hoechststrafe ⟨2025, 4, 1⟩ ⟨2025, 6, 2⟩ .anstaltsordnungGrob true = .keinTatbestand :=
  anstaltsordnung_seit_2025_kein_tatbestand _ _ _ (by decide +kernel) (by decide +kernel)

/-- Die ersten Geltungstage. -/
example : untersagungRechtzeitig ⟨2024, 9, 7⟩ ⟨2024, 9, 7⟩ kalender2026 = .ja ∧
    genehmigungNoetig ⟨2020, 1, 1⟩ .oeffentlich .verzichtOeffentlichkeitsrecht false = .ja ∧
    anzeigeRechtzeitig .privat .auflassung ⟨2020, 1, 1⟩ ⟨2020, 6, 1⟩ kalender2026 = .ja := by decide +kernel

end AustrianLawLean.TirKAG.Betrieb
