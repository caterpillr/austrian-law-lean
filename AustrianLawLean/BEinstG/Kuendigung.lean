import AustrianLawLean.AngG.Arbeitsvertrag
import AustrianLawLean.ASVG.Arbeitsunfall

/-!
# Besonderer Kündigungsschutz begünstigter Behinderter (§ 8 BEinstG)

Fassung: RIS, geltende Fassung am 5. Dezember 2026, CC BY 4.0. BEinstG § 8 (`NOR40232282`),
§ 12 (`NOR40124738`, nur Abs 1 Satz 2 zitiert), § 27 Abs 8 (`NOR40124745`, Übergangsrecht). Die Fassung
gilt seit 1. Juli 2021 unverändert; eine künftige Fassung gibt es im RIS nicht.

Zitate:
* **§ 8 Abs 1 BEinstG:** „Das Dienstverhältnis eines begünstigten Behinderten darf vom Dienstgeber,
  sofern keine längere Kündigungsfrist einzuhalten ist, nur unter Einhaltung einer Frist von vier
  Wochen gekündigt werden. Ein auf Probe vereinbartes Dienstverhältnis kann während des ersten Monates
  von beiden Teilen jederzeit gelöst werden.“
* **§ 8 Abs 2 BEinstG:** „Die Kündigung eines begünstigten Behinderten (§ 2) darf von einem
  Dienstgeber erst dann ausgesprochen werden, wenn der Behindertenausschuss (§ 12) nach Anhörung des
  Betriebsrates, der Behindertenvertrauensperson (Stellvertreter) oder der Personalvertretung im Sinne
  des Bundes-Personalvertretungsgesetzes bzw. der entsprechenden landesgesetzlichen Vorschriften
  zugestimmt hat; dem Dienstnehmer kommt in diesem Verfahren Parteistellung zu. Eine Kündigung ohne
  vorherige Zustimmung des Behindertenausschusses ist rechtsunwirksam, wenn nicht in Ausnahmefällen
  nachträglich die Zustimmung erteilt wird. Diese Zustimmung ist nicht zu erteilen, wenn die
  Zugehörigkeit zum Personenkreis der begünstigten Behinderten die Folge eines Arbeitsunfalles gemäß
  § 175f des Allgemeinen Sozialversicherungsgesetzes (ASVG), BGBl. Nr. 189/1955 ist. Ein
  Ausnahmefall, der die Zustimmung zu einer bereits ausgesprochenen Kündigung rechtfertigt, ist dann
  gegeben, wenn dem Dienstgeber zum Zeitpunkt des Ausspruches der Kündigung nicht bekannt war und auch
  nicht bekannt sein musste, dass der Dienstnehmer dem Personenkreis der begünstigten Behinderten im
  Sinne des § 2 angehört. Abs. 4 und 4a sind anzuwenden.“
* **§ 8 Abs 3 BEinstG:** „Der Behindertenausschuß hat bei seiner Entscheidung über die Zustimmung zur
  Kündigung eines begünstigten Behinderten die besondere Schutzbedürftigkeit des Dienstnehmers zu
  berücksichtigen und unter Beachtung des § 6 zu prüfen, ob dem Dienstnehmer der Verlust seines
  Arbeitsplatzes zugemutet werden kann.“
* **§ 8 Abs 4 BEinstG (Einleitung):** „Die Fortsetzung des Dienstverhältnisses wird dem Dienstgeber
  insbesondere dann nicht zugemutet werden können, wenn a) der Tätigkeitsbereich des begünstigten
  Behinderten entfällt und der Dienstgeber nachweist, daß der begünstigte Behinderte trotz seiner
  Zustimmung an einem anderen geeigneten Arbeitsplatz ohne erheblichen Schaden nicht weiterbeschäftigt
  werden kann;“ (lit b: Unfähigkeit zur vereinbarten Arbeit ohne absehbare Wiederherstellung, lit c:
  beharrliche Pflichtverletzung mit entgegenstehenden Gründen der Arbeitsdisziplin).
* **§ 8 Abs 4a BEinstG:** „Bei der Entscheidung über die Zustimmung zur Kündigung eines begünstigten
  Behinderten ist auch das Diskriminierungsverbot des § 7b Abs. 1 zu berücksichtigen.“
* **§ 8 Abs 5 BEinstG Satz 2:** „Finden auf die Kündigung eines begünstigten Behinderten die Abs. 2 bis
  4 Anwendung, gelten die Bestimmungen des § 105 Abs. 2 bis 6 des Arbeitsverfassungsgesetzes, BGBl. Nr.
  22/1974, bzw. die im Sinne des Landarbeitsgesetzes 2021, BGBl. I Nr. 78/2021, für land- und
  forstwirtschaftliche Arbeiter und Angestellte erlassenen Vorschriften nicht.“
* **§ 8 Abs 6 BEinstG:** „Abs. 2 bis 4 finden auf das Dienstverhältnis keine Anwendung, a) wenn dem
  Behinderten als Mitglied des Betriebsrates (Jugendvertrauensrates) bzw. als Personalvertreter der
  besondere Kündigungsschutz auf Grund der §§ 120 und 121 des Arbeitsverfassungsgesetzes bzw. der im
  Sinne des Landarbeitsgesetzes 2021, BGBl. I Nr. 78/2021, für land- und forstwirtschaftliche Arbeiter
  und Angestellte erlassenen Vorschriften oder des § 27 Abs. 2 des Bundes-Personalvertretungsgesetzes
  und ähnlicher landesrechtlicher Vorschriften zusteht; b) wenn das Dienstverhältnis zum Zeitpunkt des
  Ausspruches der Kündigung noch nicht länger als vier Jahre bestanden hat, es sei denn die
  Feststellung der Begünstigteneigenschaft erfolgt innerhalb dieses Zeitraumes, wobei während der
  ersten sechs Monate nur die Feststellung der Begünstigteneigenschaft infolge eines Arbeitsunfalles
  diese Rechtsfolge auslöst, oder es erfolgt ein Arbeitsplatzwechsel innerhalb eines Konzerns.“
* **§ 27 Abs 8 BEinstG:** „§ 8 Abs. 6 lit. b in der Fassung dieses Bundesgesetzes findet auf jene
  Dienstverhältnisse Anwendung, die nach dem 31. Dezember 2010 neu begründet werden.“ Für davor begründete
  Dienstverhältnisse gilt § 8 Abs 6 lit b in der Fassung vom 31. Dezember 2010 (Abfrage mit
  `--datum 2010-12-31`): „[…] b) wenn das Dienstverhältnis zum Zeitpunkt des Ausspruches der Kündigung noch
  nicht länger als sechs Monate bestanden hat, es sei denn, die Feststellung der Begünstigteneigenschaft
  erfolgt innerhalb dieses Zeitraumes infolge eines Arbeitsunfalles im Sinne des § 14 Abs. 1 lit. b oder es
  erfolgt ein Arbeitsplatzwechsel innerhalb eines Konzerns.“
* **§ 12 Abs 1 Satz 2 BEinstG:** „Der Dienstgeber ist verpflichtet, vor Einleitung eines
  Kündigungsverfahrens gemäß § 8 dieses Bundesgesetzes den Betriebsrat bzw. die Personalvertretung und
  die Behindertenvertrauensperson zu verständigen, der/die innerhalb einer Woche hiezu Stellung nehmen
  kann.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "BEinstG §8" --gericht Justiz` (32 Treffer, zehn gezeigt).
* **OGH RS0052626** (ECLI:AT:OGH0002:1990:RS0052626): „Wurde der Behindertenausschuss nicht
  eingeschaltet, ist die Kündigung jedenfalls rechtsunwirksam und der Behinderte berechtigt, eine
  Klage auf Feststellung des aufrechten Bestandes des Dienstverhältnisses einzubringen. In diesem
  Verfahren ist keine Interessenabwägung zwischen den Interessen des Arbeitgebers an der Beendigung
  des Dienstverhältnisses und den Interessen des Dienstnehmers und der Weiterbeschäftigung
  vorzunehmen.“ Das bestätigt den Gesetzeswortlaut („rechtsunwirksam“); im Modell
  `ohne_zustimmung_nie_wirksam`.
* **OGH RS0052630** (ECLI:AT:OGH0002:1991:RS0052630): „Da andernfalls der Kündigungsschutz umgangen
  werden könnte, löst die ungerechtfertigte Entlassung das Arbeitsverhältnis des Behinderten
  allerdings nicht auf“. Das geht über den Gesetzestext hinaus (Entlassung), ist aber nicht
  modelliert; das Modell betrifft nur die Kündigung.
* **OGH RS0129631** (ECLI:AT:OGH0002:2014:RS0129631): „Der Gesetzgeber hat die Fälle, in denen die
  Ausnahme des § 8 Abs 6 lit b BEinstG nicht greifen soll, klar geregelt und auf „die Feststellung“
  der begünstigten Eigenschaft abgestellt und darauf, dass diese nicht erst während des
  Dienstverhältnisses erfolgt sein darf. Damit hat er aber klar auf die zeitliche Lagerung der
  „Feststellung“ und nicht darauf abgestellt, auf welchen Zeitpunkt diese zurückwirkt.“ Das Modell
  stellt deshalb auf den Monat der Feststellung ab (`Feststellung.imDienstverhaeltnis`), nicht auf
  den Zeitpunkt, auf den sie zurückwirkt.
* **OGH RS0129177** (ECLI:AT:OGH0002:2013:RS0129177): „Begünstigte Behinderte, die nach dem 31. 12. 2010
  neu eingestellt werden, haben nunmehr vier Jahre lang keinen besonderen Kündigungsschutz.
  Arbeitnehmer, die im Zeitpunkt der Einstellung (noch) nicht begünstigte Behinderte sind, können -
  jedenfalls nach Ablauf der ersten sechs Monate des Dienstverhältnisses - nur mit vorheriger Zustimmung
  des Behindertenausschusses rechtswirksam gekündigt werden.“ Das Modell setzt das um: die Wartezeit von
  vier Jahren nur für Dienstverhältnisse ab 2011 (`begruendetVor2011`), sonst sechs Monate.
* **ErläutRV 981 BlgNR XXIV. GP, S 179 (Budgetbegleitgesetz 2011, „Zu Z 5 [§ 8 Abs. 2 BEinstG], 6 [§ 8 Abs.
  6 lit. b BEinstG] und 28 [§ 27 Abs. 8 BEinstG]“):** „Nunmehr soll für Dienstverhältnisse, die ab dem 1.
  Jänner 2011 neu begründet werden, für einen Zeitraum von achtundvierzig Monaten – abgesehen von den taxativ
  aufgezählten Ausnahmefällen – der besondere Kündigungsschutz nicht zur Anwendung gelangen. Dabei sind
  Sachverhalte, die unter die Bestimmungen des Arbeitsvertragsrechts-Anpassungsgesetzes zu subsumieren sind,
  nicht als Begründung eines neuen Dienstverhältnisses zu werten.“ Danach ist eine Neubegründung ab 2011
  grundsätzlich ein neues Dienstverhältnis (Auslegung; ausgenommen sind nur Sachverhalte nach dem AVRAG). Ein 2009 begründetes, 2012
  beendetes und 2013 beim selben Dienstgeber neu begründetes Dienstverhältnis ist daher im Modell mit
  `begruendetVor2011 := false` anzusetzen (vier Jahre ab 2013); Rechtsprechung zur Unterbrechung oder zur
  Aneinanderreihung (Kettenverträge, Umgehung) wurde nicht gefunden (OGH 9 ObA 26/22x, Rz 11, rechnet eine
  frühere Überlassung als Leiharbeitskraft nicht zusammen: dort kommt „eine Ausnahme allenfalls bei einem
  Arbeitsplatzwechsel innerhalb eines Konzerns“ in Betracht).
  Issue #52, offen: Ob eine Unterbrechung von wenigen Tagen über den 1. 1. 2011 ein neues Dienstverhältnis
  begründet (Lesart A, `begruendetVor2011 := false`, Dauer ab Neubeginn) oder das alte fortsetzt (Lesart B,
  `begruendetVor2011 := true`, Dauer samt Vordienstzeit), ist nicht entschieden; das Modell folgt der
  Neubegründung (Lesart A). Beide Lesarten zeigt `unterbrechung_ueber_2011_zwei_lesarten`.
  Abgefragt (Issue #52, Stand 9. 12. 2026): RIS Justiz, Norm „BEinstG §8“ (32 Treffer, nur Rechtssätze) mit
  den Suchworten Unterbrechung, Kettenvertrag, Vordienstzeiten, Wiedereinstellung, Karenz, „neu begründet“
  (jeweils 0 Treffer; einzeln: „neu“ nur RS0129177, „begründet“ nur ein Rechtssatz zu 9 ObA 48/08m ohne Bezug zur Unterbrechung); Norm „BEinstG §27“ (0
  Treffer); Volltext ohne Normfilter („Behinderteneinstellungsgesetz“, „begünstigter Behinderter“,
  „Kettenarbeitsverträge“ usw.) ohne Entscheidung zur Unterbrechung; Entscheidungstext OGH 9 ObA 96/13b
  (26. 11. 2013, JJT_20131126_OGH0002_009OBA00096_13B0000_000, Beschäftigung ab 10. 8. 2011) gelesen: betrifft
  nur die Lage der Feststellung, nicht die Unterbrechung. Eine Entscheidung zur Zusammenrechnung von
  Vordienstzeiten bei der Wartezeit des § 8 Abs 6 lit b wurde nicht gefunden.
* **OGH RS0107830** (ECLI:AT:OGH0002:1997:RS0107830): „Es besteht eine Pflicht des Dienstnehmers, die
  ihm bekannte Eigenschaft als begünstigter Behinderter dem Dienstgeber mitzuteilen, weil es sich
  dabei um eine Angelegenheit handelt, die infolge gesetzlicher Bestimmungen unmittelbar Einfluss auf
  die Gestaltung des Arbeitsverhältnisses hat.“ Nicht modelliert; im Modell ist die Kenntnis des
  Dienstgebers ein Parameter (`unbekanntUndNichtErkennbar`).
* **OGH RS0128626** (ECLI:AT:OGH0002:2013:RS0128626, gekürzt): Ein begünstigter Behinderter „kann
  wegen Dienstunfähigkeit nach § 27 Z 2 AngG […] nur dann entlassen werden, wenn feststeht, dass er
  nicht nur im Rahmen seiner arbeitsvertraglich geschuldeten Leistung oder trotz seiner Zustimmung an
  einem anderen geeigneten Arbeitsplatz ohne erheblichen Schaden nicht weiterbeschäftigt werden kann
  (§ 8 Abs 4 lit b BEinstG), sondern der begünstige Behinderte aufgrund seiner mangelnden
  Leistungsfähigkeit […] überhaupt am allgemeinen Arbeitsmarkt nicht mehr arbeitsfähig ist.“ Nicht
  modelliert (Entlassung).

## Befunde

* **Ohne Zustimmung nie wirksam (`ohne_zustimmung_nie_wirksam`):** Gilt der Schutz und fehlt die
  Zustimmung des Behindertenausschusses, ist die Kündigung im Modell rechtsunwirksam (oder die
  Zustimmung ist ausgeschlossen); sie wird nie als wirksam ausgegeben.
* **Vier Jahre Wartezeit, aber nur für neue Dienstverhältnisse (`nach_vier_jahren_geschuetzt`,
  `schutz_monoton_in_dauer`, `vor_2011_nur_sechs_monate`):** Wer begünstigt ist, kein Betriebsratsmitglied
  ist und länger als vier Jahre beschäftigt ist, ist immer geschützt; mehr Dienstzeit nimmt den Schutz
  nie. Die vier Jahre gelten nur für Dienstverhältnisse, die nach dem 31. Dezember 2010 begründet wurden
  (§ 27 Abs 8); für ältere gilt die Wartezeit von sechs Monaten.
* **Feststellung im Dienstverhältnis (`beispiele_wartezeit`):** Wird die Begünstigteneigenschaft erst im
  Dienstverhältnis festgestellt, gilt der Schutz ab der Feststellung, in den ersten sechs Monaten aber
  nur bei Folge eines Arbeitsunfalls.
* **Arbeitsunfall (`arbeitsunfall_zustimmung_ausgeschlossen`):** Ist die Zugehörigkeit zum Kreis die
  Folge eines Arbeitsunfalls nach § 175f ASVG, gibt es keine Zustimmung, auch nicht nachträglich.
* **Entweder Behinderteneinstellungsgesetz oder ArbVG (`entweder_beinstg_oder_arbvg`):** § 8 Abs 2 bis 4
  und § 105 Abs 2 bis 6 ArbVG schließen einander aus (§ 8 Abs 5 Satz 2).
* **Die Vier-Wochen-Frist greift bei den gesetzlichen Fristen nie
  (`gesetzliche_frist_nie_unter_vier_wochen`):** Die gesetzliche Arbeitgeberfrist nach AngG und ABGB ist
  nie kürzer als vier Wochen; § 8 Abs 1 wirkt nur gegenüber kürzeren Fristen aus anderen Quellen.

**Annahmen:** (1) Zeiten sind ganze Monate seit Beginn des Dienstverhältnisses; „nicht länger als vier
Jahre“ heißt höchstens 48 Monate, „während der ersten sechs Monate“ heißt Monat 0 bis 5; in der Fassung
bis 2010 heißt „nicht länger als sechs Monate“ höchstens 6 Monate und „innerhalb dieses Zeitraumes“ die
Monate 0 bis 6. (2) Die
Begünstigteneigenschaft zum Zeitpunkt der Kündigung ist ein Parameter (`beguenstigt`), der Nachweis
nach § 14 ist nicht modelliert. (3) „Innerhalb dieses Zeitraumes“ heißt: Feststellung spätestens im
Monat 48; ob sie vor dem Ausspruch der Kündigung liegen muss, sagt der Wortlaut nicht und ist nicht
entschieden.

## Nicht modelliert

* Die Entscheidung des Behindertenausschusses (§ 8 Abs 3 und 4, Ermessen und unbestimmte Begriffe:
  Zumutbarkeit, Schutzbedürftigkeit), das Verfahren (Parteistellung, § 12), Anhörung und die
  Wochenfrist nach § 12 Abs 1, Krisenintervention.
* Dass die Kündigung auch sonst zulässig sein muss (§ 8 Abs 5 Satz 1: gesetzliche Bestimmungen mit
  zusätzlichen Voraussetzungen bleiben unberührt), Entlassung (allgemeines Entlassungsrecht,
  RS0108889), Beendigung kraft Gesetzes im öffentlichen Dienst (§ 8a).
* Kollektivvertragliche oder branchenübliche Kündigungsfristen: Sie sind der Eingabewert der
  Hilfsfunktion `fristBeiBegruenstigten`.
* Die Sonderregeln für land- und forstwirtschaftliche Arbeiter und den Bundesdienst.
* Dienstverhältnisse, die vor dem 1. Juli 2001 begründet wurden (§ 27 Abs 4 und 5 BEinstG, frühere
  Fassungen des § 8 Abs 6 lit b): Das Modell wendet auf alle Dienstverhältnisse vor 2011 die
  Sechs-Monats-Regel der Fassung bis 2010 an.
* Der Bezug des Arbeitsunfalls: § 8 Abs 2 nennt „§ 175f“ ASVG; diesen Paragraphen gibt es im RIS nicht
  (Abfrage `ris.py ASVG § 175f`: „Nichts gefunden“), gemeint ist wohl § 175 ASVG (Arbeitsunfall,
  `ASVG.Arbeitsunfall`; **Annahme**). Das Modell nimmt den Arbeitsunfall als Parameter; `arbeitsunfallNachAsvg`
  verbindet ihn mit § 175 Abs 1 ASVG.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.BEinstG.Kuendigung

open AngG.Arbeitsvertrag

/-- Wann die Begünstigteneigenschaft festgestellt wurde (§ 8 Abs 6 lit b; OGH RS0129631: es zählt die
    zeitliche Lage der Feststellung). -/
inductive Feststellung where
  /-- Schon vor Beginn des Dienstverhältnisses festgestellt. -/
  | vorDienstbeginn
  /-- Im Dienstverhältnis, im angegebenen Monat seit dessen Beginn. -/
  | imDienstverhaeltnis (monat : Nat)
  /-- Noch nicht festgestellt. -/
  | keine
  deriving DecidableEq, Repr

/-- Das Dienstverhältnis zum Zeitpunkt der Kündigung. -/
structure Dienstverhaeltnis where
  /-- Bestand des Dienstverhältnisses beim Ausspruch der Kündigung, in ganzen Monaten. -/
  dauerMonate : Nat
  /-- § 8 Abs 2: Der Dienstnehmer gehört zum Kreis der begünstigten Behinderten (§ 2). -/
  beguenstigt : Bool
  /-- § 8 Abs 6 lit b: Zeitpunkt der Feststellung. -/
  feststellung : Feststellung := .keine
  /-- § 8 Abs 2 Satz 3 und Abs 6 lit b: Die Zugehörigkeit ist die Folge eines Arbeitsunfalls nach
      § 175f ASVG. -/
  arbeitsunfall : Bool := false
  /-- § 8 Abs 6 lit b letzter Teil: Arbeitsplatzwechsel innerhalb eines Konzerns. -/
  konzernwechsel : Bool := false
  /-- § 8 Abs 6 lit a: besonderer Kündigungsschutz nach §§ 120, 121 ArbVG (Betriebsrat,
      Jugendvertrauensrat) oder als Personalvertreter. -/
  betriebsratsmitglied : Bool := false
  /-- § 27 Abs 8: Das Dienstverhältnis wurde vor dem 1. Jänner 2011 begründet; dann gilt § 8 Abs 6 lit b
      in der Fassung bis 2010 (sechs Monate statt vier Jahre). Eine Neubegründung nach 2010 nach früherer
      Beendigung ist ein neues Dienstverhältnis (`false`), außer es liegt ein Fall des AVRAG vor (ErläutRV 981
      BlgNR XXIV. GP, S 179). -/
  begruendetVor2011 : Bool := false
  deriving DecidableEq, Repr

/-- Wartezeit des § 8 Abs 6 lit b in Monaten: vier Jahre für Dienstverhältnisse, die nach dem 31. Dezember
    2010 begründet wurden, sonst sechs Monate (§ 27 Abs 8, Fassung bis 2010). -/
def Dienstverhaeltnis.wartezeitMonate (d : Dienstverhaeltnis) : Nat :=
  if d.begruendetVor2011 then 6 else 48

/-- § 8 Abs 6 lit b: Feststellung innerhalb der Wartezeit. Neue Fassung: innerhalb der vier Jahre, in den
    ersten sechs Monaten aber nur infolge eines Arbeitsunfalls. Fassung bis 2010 (Dienstverhältnisse vor
    2011): innerhalb der sechs Monate nur infolge eines Arbeitsunfalls. -/
def Dienstverhaeltnis.feststellungImZeitraum (d : Dienstverhaeltnis) : Bool :=
  match d.feststellung with
  | .imDienstverhaeltnis m =>
    decide (m ≤ d.wartezeitMonate) && (d.arbeitsunfall || (!d.begruendetVor2011 && decide (6 ≤ m)))
  | _ => false

/-- § 8 Abs 6 lit b: Ausnahme von Abs 2 bis 4, wenn das Dienstverhältnis noch nicht länger als die Wartezeit
    (vier Jahre, für Dienstverhältnisse vor 2011 sechs Monate) bestanden hat, es sei denn Feststellung im
    Zeitraum oder Konzernwechsel. -/
def Dienstverhaeltnis.ausnahmeWartezeit (d : Dienstverhaeltnis) : Bool :=
  decide (d.dauerMonate ≤ d.wartezeitMonate) && !d.feststellungImZeitraum && !d.konzernwechsel

/-- § 8 Abs 2 bis 4 gelten: begünstigt, kein Ausschluss nach Abs 6 lit a oder lit b. -/
def Dienstverhaeltnis.schutz (d : Dienstverhaeltnis) : Bool :=
  d.beguenstigt && !d.betriebsratsmitglied && !d.ausnahmeWartezeit

/-- Zustimmung des Behindertenausschusses (§ 8 Abs 2). -/
inductive Zustimmung where
  | keine
  | vorher
  | nachtraeglich
  deriving DecidableEq, Repr

/-- Wirkung einer Kündigung nach § 8. `keinBesondererSchutz` heißt nur: § 8 Abs 2 bis 4 gelten nicht,
    die Kündigung richtet sich nach dem übrigen Recht (nicht: sie ist wirksam). -/
inductive Wirkung where
  /-- § 8 Abs 2 bis 4 gelten nicht (Abs 6, oder nicht begünstigt); übriges Recht, etwa § 105 ArbVG. -/
  | keinBesondererSchutz
  /-- Zustimmung liegt vor: die Kündigung ist nach § 8 zulässig (weitere Voraussetzungen unberührt,
      Abs 5 Satz 1). -/
  | zustimmungLiegtVor
  /-- Ausnahmefall: nachträgliche Zustimmung, weil der Dienstgeber die Eigenschaft nicht kannte und
      nicht kennen musste (Abs 2 Satz 4). -/
  | nachtraeglichZugestimmt
  /-- Ohne vorherige Zustimmung: rechtsunwirksam (Abs 2 Satz 2). -/
  | rechtsunwirksam
  /-- Die Zustimmung ist nicht zu erteilen: Arbeitsunfall (Abs 2 Satz 3). -/
  | zustimmungAusgeschlossen
  deriving DecidableEq, Repr

/-- § 8 Abs 2 bis 6: Wirkung der Kündigung. `unbekanntUndNichtErkennbar`: dem Dienstgeber war die
    Eigenschaft nicht bekannt und musste es auch nicht sein (Abs 2 Satz 4). -/
def wirkung (d : Dienstverhaeltnis) (z : Zustimmung) (unbekanntUndNichtErkennbar : Bool) : Wirkung :=
  if !d.schutz then .keinBesondererSchutz
  else if d.arbeitsunfall then .zustimmungAusgeschlossen
  else match z with
    | .vorher => .zustimmungLiegtVor
    | .nachtraeglich => if unbekanntUndNichtErkennbar then .nachtraeglichZugestimmt else .rechtsunwirksam
    | .keine => .rechtsunwirksam

/-- Der Arbeitsunfall im Sinn des § 8 Abs 2 Satz 3 (dort „§ 175f ASVG“, gemeint wohl § 175 ASVG, **Annahme**):
    örtlicher, zeitlicher und ursächlicher Zusammenhang nach § 175 Abs 1 ASVG, siehe
    `ASVG.Arbeitsunfall.arbeitsunfall`. -/
def arbeitsunfallNachAsvg (oertlich zeitlich ursaechlich : Bool) : Bool :=
  ASVG.Arbeitsunfall.arbeitsunfall oertlich zeitlich ursaechlich

/-- § 8 Abs 5 Satz 2: § 105 Abs 2 bis 6 ArbVG gelten nur, wenn Abs 2 bis 4 nicht anzuwenden sind. -/
def arbVG105Anwendbar (d : Dienstverhaeltnis) : Bool := !d.schutz

/-- § 8 Abs 1 Satz 1: Kündigungsfrist des Dienstgebers gegenüber einem begünstigten Behinderten:
    mindestens vier Wochen, sofern keine längere Frist einzuhalten ist. -/
def fristBeiBegruenstigten (einzuhalten : FristDauer) : FristDauer :=
  if einzuhalten.inTagen < 28 then .wochen 4 else einzuhalten

/-- § 8 Abs 1 Satz 2: Ein Probedienstverhältnis kann während des ersten Monats von beiden Teilen
    jederzeit gelöst werden (Monate seit Beginn: 0 heißt innerhalb des ersten Monats). -/
def probeJederzeitLoesbar (monateSeitBeginn : Nat) : Bool := decide (monateSeitBeginn < 1)

/-- Befund: Ohne Zustimmung wird die Kündigung nie als wirksam ausgegeben. -/
theorem ohne_zustimmung_nie_wirksam (d : Dienstverhaeltnis) (u : Bool) (h : d.schutz = true) :
    wirkung d .keine u = .rechtsunwirksam ∨ wirkung d .keine u = .zustimmungAusgeschlossen := by
  unfold wirkung
  rw [h]
  by_cases ha : d.arbeitsunfall = true <;> simp [ha]

/-- Befund: Mit Arbeitsunfall gibt es keine Zustimmung, vorher wie nachträglich. -/
theorem arbeitsunfall_zustimmung_ausgeschlossen (d : Dienstverhaeltnis) (z : Zustimmung) (u : Bool)
    (h : d.schutz = true) (ha : d.arbeitsunfall = true) :
    wirkung d z u = .zustimmungAusgeschlossen := by
  simp [wirkung, h, ha]

/-- Befund: Ein Betriebsratsmitglied hat nur den Schutz des ArbVG, nicht den des § 8 Abs 2 bis 4. -/
theorem betriebsrat_schliesst_aus (d : Dienstverhaeltnis) (z : Zustimmung) (u : Bool)
    (h : d.betriebsratsmitglied = true) : wirkung d z u = .keinBesondererSchutz := by
  simp [wirkung, Dienstverhaeltnis.schutz, h]

/-- Befund: Nach mehr als vier Jahren ist ein begünstigter Behinderter ohne Betriebsratsschutz immer
    geschützt, gleich wann die Eigenschaft festgestellt wurde und ob das Dienstverhältnis vor oder nach
    2010 begründet wurde. -/
theorem nach_vier_jahren_geschuetzt (d : Dienstverhaeltnis) (hb : d.beguenstigt = true)
    (hr : d.betriebsratsmitglied = false) (hd : 48 < d.dauerMonate) : d.schutz = true := by
  have hw : d.wartezeitMonate ≤ 48 := by
    unfold Dienstverhaeltnis.wartezeitMonate
    split <;> omega
  simp [Dienstverhaeltnis.schutz, Dienstverhaeltnis.ausnahmeWartezeit, hb, hr]
  omega

/-- Befund: Mehr Dienstzeit nimmt den Schutz nie. -/
theorem schutz_monoton_in_dauer (d : Dienstverhaeltnis) (m : Nat) (hm : d.dauerMonate ≤ m)
    (h : d.schutz = true) : { d with dauerMonate := m }.schutz = true := by
  have hf : ({ d with dauerMonate := m } : Dienstverhaeltnis).feststellungImZeitraum
      = d.feststellungImZeitraum := rfl
  have hw : ({ d with dauerMonate := m } : Dienstverhaeltnis).wartezeitMonate = d.wartezeitMonate := rfl
  simp only [Dienstverhaeltnis.schutz, Dienstverhaeltnis.ausnahmeWartezeit, hf, hw] at h ⊢
  cases hb : d.beguenstigt <;> cases hr : d.betriebsratsmitglied <;>
    cases hz : d.feststellungImZeitraum <;> cases hk : d.konzernwechsel <;>
    simp [hb, hr, hz, hk] at h ⊢
  · omega

/-- Befund (§ 27 Abs 8): Für ein Dienstverhältnis, das vor 2011 begründet wurde, gilt die Wartezeit von
    sechs Monaten: Nach sieben Monaten ist der begünstigte Behinderte geschützt, bei einem gleich langen
    Dienstverhältnis nach 2010 noch nicht. -/
theorem vor_2011_nur_sechs_monate :
    ({ dauerMonate := 7, beguenstigt := true, feststellung := .vorDienstbeginn,
       begruendetVor2011 := true } : Dienstverhaeltnis).schutz = true ∧
    ({ dauerMonate := 7, beguenstigt := true, feststellung := .vorDienstbeginn } : Dienstverhaeltnis).schutz
      = false ∧
    ({ dauerMonate := 6, beguenstigt := true, feststellung := .vorDienstbeginn,
       begruendetVor2011 := true } : Dienstverhaeltnis).schutz = false ∧
    ({ dauerMonate := 24, beguenstigt := true, feststellung := .imDienstverhaeltnis 3,
       arbeitsunfall := true, begruendetVor2011 := true } : Dienstverhaeltnis).schutz = true := by
  decide

/-- Befund: § 8 Abs 2 bis 4 und § 105 Abs 2 bis 6 ArbVG gelten nie zugleich. -/
theorem entweder_beinstg_oder_arbvg (d : Dienstverhaeltnis) :
    d.schutz = !arbVG105Anwendbar d := by
  simp [arbVG105Anwendbar]

/-- Befund: Die gesetzliche Arbeitgeberfrist nach AngG und ABGB ist nie kürzer als vier Wochen,
    § 8 Abs 1 ändert sie also nicht. -/
theorem gesetzliche_frist_nie_unter_vier_wochen (art : DienstverhaeltnisArt) (j : Nat) :
    fristBeiBegruenstigten (gesetzlicheAgFrist art j) = gesetzlicheAgFrist art j := by
  unfold fristBeiBegruenstigten
  split
  · rename_i h
    exfalso
    revert h
    cases art <;> simp only [gesetzlicheAgFrist, agKuendigungsfristRegulaer] <;>
      (repeat' split) <;> simp [FristDauer.inTagen]
  · rfl

/-- Beispiele zur Wartezeit: 24 Monate im Dienst, schon vor Dienstbeginn begünstigt: kein Schutz
    (Ausnahme der ersten vier Jahre); 49 Monate: Schutz; Feststellung im Monat 10: Schutz; im Monat 3:
    kein Schutz, außer bei Arbeitsunfall; Konzernwechsel: Schutz; Betriebsrat: kein Schutz; nicht
    begünstigt: kein Schutz. -/
theorem beispiele_wartezeit :
    ({ dauerMonate := 24, beguenstigt := true, feststellung := .vorDienstbeginn } : Dienstverhaeltnis).schutz
      = false ∧
    ({ dauerMonate := 49, beguenstigt := true, feststellung := .vorDienstbeginn } : Dienstverhaeltnis).schutz
      = true ∧
    ({ dauerMonate := 24, beguenstigt := true, feststellung := .imDienstverhaeltnis 10 } : Dienstverhaeltnis).schutz
      = true ∧
    ({ dauerMonate := 24, beguenstigt := true, feststellung := .imDienstverhaeltnis 3 } : Dienstverhaeltnis).schutz
      = false ∧
    ({ dauerMonate := 24, beguenstigt := true, feststellung := .imDienstverhaeltnis 3,
       arbeitsunfall := true } : Dienstverhaeltnis).schutz = true ∧
    ({ dauerMonate := 24, beguenstigt := true, feststellung := .vorDienstbeginn,
       konzernwechsel := true } : Dienstverhaeltnis).schutz = true ∧
    ({ dauerMonate := 60, beguenstigt := true, betriebsratsmitglied := true } : Dienstverhaeltnis).schutz
      = false ∧
    ({ dauerMonate := 60, beguenstigt := false } : Dienstverhaeltnis).schutz = false := by
  decide

/-- Issue #52, zwei Lesarten: Ein Dienstverhältnis, das 2009 begründet wurde, endet am 29. 12. 2010 und wird
    am 3. 1. 2011 beim selben Dienstgeber neu begründet; gekündigt wird nach 30 Monaten seit der
    Wiedereinstellung (54 Monate samt 24 Monaten Vordienstzeit). Lesart A (Neubegründung, ErläutRV 981 BlgNR
    XXIV. GP, S 179): Wartezeit vier Jahre, 30 Monate, kein Schutz. Lesart B (das alte Dienstverhältnis
    dauert fort, Zusammenrechnung): Wartezeit sechs Monate, Schutz. Die Rechtsprechung entscheidet das nicht
    (siehe Kopf); das Modell folgt A. Gegenprobe zu A: Mit 49 Monaten seit der Wiedereinstellung besteht auch
    nach A Schutz. -/
theorem unterbrechung_ueber_2011_zwei_lesarten :
    ({ dauerMonate := 30, beguenstigt := true, feststellung := .vorDienstbeginn,
       begruendetVor2011 := false } : Dienstverhaeltnis).schutz = false ∧
    ({ dauerMonate := 54, beguenstigt := true, feststellung := .vorDienstbeginn,
       begruendetVor2011 := true } : Dienstverhaeltnis).schutz = true ∧
    ({ dauerMonate := 49, beguenstigt := true, feststellung := .vorDienstbeginn,
       begruendetVor2011 := false } : Dienstverhaeltnis).schutz = true := by
  decide

/-- Beispiel zum Arbeitsunfall: Nur mit örtlichem, zeitlichem und ursächlichem Zusammenhang nach § 175
    ASVG ist die Zustimmung ausgeschlossen (Feststellung im Monat 3, Dienstverhältnis ab 2011). -/
example :
    let franz (u : Bool) : Dienstverhaeltnis :=
      { dauerMonate := 3, beguenstigt := true, feststellung := .imDienstverhaeltnis 2, arbeitsunfall := u }
    wirkung (franz (arbeitsunfallNachAsvg true true true)) .vorher false = .zustimmungAusgeschlossen ∧
    wirkung (franz (arbeitsunfallNachAsvg true true false)) .vorher false = .keinBesondererSchutz := by
  decide

/-- Beispiele für alle Ausgänge von `wirkung`: Schutz mit vorheriger Zustimmung, ohne, nachträglich
    im Ausnahmefall und ohne Ausnahmefall, Arbeitsunfall, und kein Schutz. -/
example :
    let d : Dienstverhaeltnis := { dauerMonate := 60, beguenstigt := true }
    wirkung d .vorher false = .zustimmungLiegtVor ∧
    wirkung d .keine false = .rechtsunwirksam ∧
    wirkung d .nachtraeglich true = .nachtraeglichZugestimmt ∧
    wirkung d .nachtraeglich false = .rechtsunwirksam ∧
    wirkung { d with arbeitsunfall := true } .vorher false = .zustimmungAusgeschlossen ∧
    wirkung { d with dauerMonate := 12 } .keine false = .keinBesondererSchutz := by
  decide

/-- Beispiele: Fristen und Probezeit. Eine kürzere Frist von zwei Wochen aus anderer Quelle wird auf
    vier Wochen angehoben, sechs Wochen oder zwei Monate bleiben; die gesetzliche Frist eines
    Angestellten mit sechs Dienstjahren (drei Monate) bleibt; die Probezeit ist im ersten Monat frei
    lösbar, danach nicht mehr. -/
example :
    fristBeiBegruenstigten (.wochen 2) = .wochen 4 ∧
    fristBeiBegruenstigten (.wochen 6) = .wochen 6 ∧
    fristBeiBegruenstigten (.monate 2) = .monate 2 ∧
    fristBeiBegruenstigten (gesetzlicheAgFrist .angestellter 6) = .monate 3 ∧
    probeJederzeitLoesbar 0 = true ∧ probeJederzeitLoesbar 1 = false := by
  decide

end AustrianLawLean.BEinstG.Kuendigung
