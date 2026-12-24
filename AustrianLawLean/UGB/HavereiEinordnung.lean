import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.UGB.ReederReederei

/-!
# Seehandel: große und besondere Haverei, Einordnung und Verteilung (§§ 700 bis 703, 706, 707 UGB)

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 700 (`NOR12022237`), § 701 (`NOR12022238`), § 702 (`NOR12022239`), § 703 (`NOR12022240`), § 706 (`NOR12022243`), § 707 (`NOR12022244`).

Fünftes Buch ‚Seehandel‘, Siebenter Abschnitt ‚Haverei‘, Erster Titel ‚Große (gemeinschaftliche) Haverei und besondere Haverei‘. Die Bestimmungen stehen laut RIS seit 1. 3. 1939 in Kraft; eine frühere Fassung ist nicht gespeichert, das Modell nimmt kein Datum. **Geltung:** formell geltendes Recht, selten angewendet, so in OGH 7Ob116/17k, 7Ob212/10t und 6Ob295/98w (Paket 10; RIS-Anmerkung zu § 662: keine österreichischen Häfen). Die Anteilsrechnung (§§ 716 ff) kommt in einem späteren Paket.

Modelliert ist eine Einordnung: Ist ein Schaden oder sind Kosten große oder besondere Haverei? Sie folgt dem Grundtatbestand (§ 700), den ‚namentlich‘ genannten Fällen (§ 706, mit eigenen Bedingungen), den Fiktionen der besonderen Haverei (§ 707) und der Auffangregel (§ 701). Dazu kommen die Verteilung (§ 703, § 706 Z 3 Satz 3), die Träger (§ 700 Abs 2, § 701 Abs 2) und die Folgen eines Verschuldens (§ 702).

Zitate:
* **§ 700 UGB:**
  * § 700 Abs 1: „Alle Schäden, die dem Schiffe oder der Ladung oder beiden zum Zwecke der Errettung beider aus einer gemeinsamen Gefahr von dem Schiffer oder auf dessen Geheiß vorsätzlich zugefügt werden, sowie auch die durch solche Maßregeln ferner verursachten Schäden, ingleichen die Kosten, die zu demselben Zwecke aufgewendet werden, sind große Haverei.“
  * § 700 Abs 2: „Die große Haverei wird von Schiff, Fracht und Ladung gemeinschaftlich getragen.“
* **§ 701 UGB:**
  * § 701 Abs 1: „Alle nicht zur großen Haverei gehörigen, durch einen Unfall verursachten Schäden und Kosten, soweit die letzteren nicht unter den § 621 fallen, sind besondere Haverei.“
  * § 701 Abs 2: „Die besondere Haverei wird von den Eigentümern des Schiffes und der Ladung, von jedem für sich allein, getragen.“
* **§ 702 UGB:**
  * § 702 Abs 1: „Die Anwendung der Vorschriften über die große Haverei wird dadurch nicht ausgeschlossen, daß die Gefahr infolge des Verschuldens eines Dritten oder auch eines Beteiligten herbeigeführt ist.“
  * § 702 Abs 2: „Der Beteiligte, welchem ein solches Verschulden zur Last fällt, kann jedoch nicht allein wegen des ihm entstandenen Schadens keine Vergütung fordern, sondern ist auch den Beitragspflichtigen für den Verlust verantwortlich, den sie dadurch erleiden, daß der Schaden als große Haverei zur Verteilung kommt.“
  * § 702 Abs 3: „Ist die Gefahr durch eine Person der Schiffsbesatzung verschuldet, so trägt die Folgen dieses Verschuldens auch der Reeder nach Maßgabe der §§ 485, 486.“
* **§ 703 UGB:**
  * § 703: „Die Havereiverteilung tritt nur ein, wenn sowohl das Schiff als auch die Ladung, und zwar jeder dieser Gegenstände entweder ganz oder teilweise wirklich gerettet worden ist.“
* **§ 706 UGB:**
  * § 706 Satz 1: „Große Haverei liegt namentlich in den nachstehenden Fällen vor, vorausgesetzt, daß zugleich die Erfordernisse der §§ 700, 702, 703 insoweit vorhanden sind, als in den folgenden Vorschriften nichts besonderes bestimmt ist:“
  * § 706 Z 1 Satz 1: „Wenn Waren, Schiffsteile oder Schiffsgerätschaften über Bord geworfen, Masten gekappt, Taue oder Segel weggeschnitten, Anker, Ankertaue oder Ankerketten geschlippt oder gekappt werden.“
  * § 706 Z 1 Satz 2: „Sowohl diese Schäden selbst als die durch solche Maßregeln an Schiff oder Ladung ferner verursachten Schäden gehören zur großen Haverei.“
  * § 706 Z 2 Satz 1: „Wenn zur Erleichterung des Schiffes die Ladung ganz oder teilweise in Leichterfahrzeuge übergeladen wird.“
  * § 706 Z 2 Satz 2: „Es gehört zur großen Haverei sowohl der Leichterlohn als der Schaden, der bei dem Überladen in das Leichterfahrzeug oder bei dem Rückladen in das Schiff der Ladung oder dem Schiffe zugefügt wird, sowie der Schaden, den die Ladung auf dem Leichterfahrzeug erleidet.“
  * § 706 Z 2 Satz 3: „Muß die Erleichterung im regelmäßigen Verlaufe der Reise erfolgen, so liegt große Haverei nicht vor.“
  * § 706 Z 3 Satz 1: „Wenn das Schiff absichtlich auf den Strand gesetzt wird, jedoch nur, wenn es zum Zwecke der Abwendung des Unterganges oder der Nehmung geschieht.“
  * § 706 Z 3 Satz 2: „Sowohl die durch die Strandung einschließlich der Abbringung entstehenden Schäden als auch die Kosten der Abbringung gehören zur großen Haverei.“
  * § 706 Z 3 Satz 3: „Wird das behufs der Abwendung des Untergangs auf den Strand gesetzte Schiff nicht abgebracht oder nach der Abbringung reparaturunfähig befunden (§ 479), so findet eine Havereiverteilung nicht statt.“
  * § 706 Z 3 Satz 4: „Strandet das Schiff, ohne daß die Strandung zur Rettung von Schiff und Ladung vorsätzlich herbeigeführt ist, so gehören zwar nicht die durch die Strandung veranlaßten Schäden, wohl aber die auf die Abbringung verwendeten Kosten und die zu diesem Zwecke dem Schiffe oder der Ladung absichtlich zugefügten Schäden zur großen Haverei.“
  * § 706 Z 4 Satz 1: „Wenn das Schiff zur Vermeidung einer dem Schiffe und der Ladung im Falle der Fortsetzung der Reise drohenden gemeinsamen Gefahr in einen Nothafen einläuft, insbesondere wenn das Einlaufen zur notwendigen Ausbesserung eines Schadens erfolgt, den das Schiff während der Reise erlitten hat.“
  * § 706 Z 4 Satz 2: „Es gehören in diesem Falle zur großen Haverei die Kosten des Einlaufens und des Auslaufens, die das Schiff selbst treffenden Aufenthaltskosten, die der Schiffsbesatzung während des Aufenthalts gebührende Heuer und Kost, die Auslagen für die Unterbringung der Schiffsbesatzung am Lande, solange die Besatzung nicht an Bord verbleiben kann, ferner, falls die Ladung wegen des Grundes, welcher das Einlaufen in den Nothafen herbeigeführt hat, gelöscht werden muß, die Kosten des Verbringens von Bord und an Bord sowie die Kosten der Aufbewahrung der Ladung am Lande bis zu dem Zeitpunkte, in welchem sie wieder an Bord gebracht werden kann.“
  * § 706 Z 4 Satz 3: „Die sämtlichen Aufenthaltskosten kommen nur für die Zeit der Fortdauer des Grundes in Rechnung, der das Einlaufen in den Nothafen herbeigeführt hat.“
  * § 706 Z 4 Satz 4: „Liegt der Grund in einer notwendigen Ausbesserung des Schiffes, so kommen außerdem die Aufenthaltskosten nur bis zu dem Zeitpunkt in Rechnung, in welchem die Ausbesserung hätte vollendet sein können.“
  * § 706 Z 4 Satz 5: „Die Kosten der Ausbesserung des Schiffes gehören nur insoweit zur großen Haverei, als der auszubessernde Schaden selbst große Haverei ist.“
  * § 706 Z 5 Satz 1: „Wenn das Schiff gegen Feinde oder Seeräuber verteidigt wird.“
  * § 706 Z 5 Satz 2: „Die bei der Verteidigung dem Schiffe oder der Ladung zugefügten Beschädigungen, der dabei verbrauchte Schießbedarf und, falls eine Person der Schiffsbesatzung bei der Verteidigung verwundet oder getötet wird, die Heilungs- und Begräbniskosten sowie die nach den §§ 553, 554 dieses Gesetzbuchs und den §§ 49, 51 der Seemannsordnung zu zahlenden Belohnungen bilden die große Haverei.“
  * § 706 Z 6 Satz 1: „Wenn im Falle der Anhaltung des Schiffes durch Feinde oder Seeräuber Schiff und Ladung losgekauft werden.“
  * § 706 Z 6 Satz 2: „Was zum Loskaufe gegeben ist, bildet nebst den durch den Unterhalt und die Auslösung der Geiseln entstehenden Kosten die große Haverei.“
  * § 706 Z 7 Satz 1: „Wenn die Beschaffung der zur Deckung der großen Haverei während der Reise erforderlichen Gelder Verluste und Kosten verursacht oder wenn durch die Auseinandersetzung unter den Beteiligten Kosten entstehen.“
  * § 706 Z 7 Satz 2: „Diese Verluste und Kosten gehören gleichfalls zur großen Haverei.“
  * § 706 Z 7 Satz 3: „Dahin werden insbesondere gezählt der Verlust an den während der Reise verkauften Gütern; die Bodmereiprämie, wenn das erforderliche Geld durch Bodmerei aufgenommen wird, und wenn dies nicht der Fall ist, die Prämie für die Versicherung des aufgewendeten Geldes, die Kosten für die Ermittlung der Schäden und für die Aufmachung der Rechnung über die große Haverei (Dispache).“
* **§ 707 UGB:**
  * § 707 Satz 1: „Nicht als große Haverei, sondern als besondere Haverei werden angesehen:“
  * § 707 Z 1: „die Verluste und Kosten, welche, wenn auch während der Reise, aus der infolge einer besonderen Haverei nötig gewordenen Beschaffung von Geld entstehen;“
  * § 707 Z 2: „die Reklamekosten, auch wenn Schiff und Ladung zusammen und beide mit Erfolg reklamiert werden;“
  * § 707 Z 3: „die durch Prangen verursachte Beschädigung des Schiffes, seines Zubehörs und der Ladung, selbst wenn, um der Strandung oder Nehmung zu entgehen, geprangt worden ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026: je Paragraph ‚UGB §N‘ und ‚HGB §N‘ (Justiz, Rechtssätze, bis 100 Treffer) für §§ 700 bis 703, 706, 707 (je 0 Treffer). Daneben die Wörter Haverei, Konnossement, Überfahrt, Überfahrtsgeld, Schiffsreise, Kreuzfahrt und Verfrachter in Rechtssätzen und Entscheidungstexten (Justiz und VwGH). Der VfGH wurde nicht abgefragt. Das Wort Haverei ergab in Rechtssätzen und Entscheidungstexten (Justiz und VwGH) 0 Treffer; zu diesen Paragraphen keine Rechtsprechung gefunden.

## Spannungen

Keine Spannung zwischen Wortlaut und Rechtsprechung belegt.

**Wortlautfragen ohne Rechtssatz** (nicht als Spannung geführt):
* § 706 verlangt die ‚Erfordernisse der §§ 700, 702, 703 insoweit‘, als die Nummern nichts Besonderes bestimmen. Das Modell führt sie als eine Wertung je Fall (ohne das Erfordernis, das die Nummer selbst ersetzt).
* § 706 Z 3 Satz 3 nimmt die Verteilung nur bei Strandung zur Abwendung des Untergangs aus, nicht bei Strandung zur Abwendung der Nehmung.
* § 706 Z 4 Satz 1 nennt die Ausbesserung eines Reiseschadens ‚insbesondere‘ innerhalb des Tatbestands ‚Vermeidung einer gemeinsamen Gefahr‘. Dass sie ohne diese Gefahr genügt, sagt der Wortlaut nicht: Steht die gemeinsame Gefahr nicht fest, die Ausbesserung aber schon, ist das Ergebnis `offen`.
* § 706 Z 3 Satz 4 nennt bei unfreiwilliger Strandung die Abbringungskosten und die absichtlichen Schäden; ob ungewollte Schäden aus der Abbringung dazugehören (Satz 2 rechnet die Abbringung zur Strandung, § 700 Abs 1 nennt ferner verursachte Schäden), sagt der Satz nicht: Das Modell gibt `offen`.
* § 706 Z 5 Satz 2 verweist für die Belohnungen auf §§ 553, 554 und auf §§ 49, 51 der Seemannsordnung. § 553 in der geltenden Fassung regelt die Krankenfürsorge und nennt keine Belohnung; die Belohnung für die Verteidigung steht in § 553b Abs 2 und § 554 Abs 2. Die Seemannsordnung ist im RIS unter diesem Titel nicht gefunden. Das Modell rechnet keine Höhe der Belohnung, sondern ordnet sie nur ein. Nach dem Satzbau (‚falls eine Person der Schiffsbesatzung … verwundet oder getötet wird‘) steht sie unter derselben Bedingung wie Heilungs- und Begräbniskosten.
* § 706 Z 7 Satz 3 nennt die Posten ‚insbesondere‘; andere Posten sind nicht ausgeschlossen.

## Befunde

* **Befund:** Geld wegen besonderer Haverei, Reklamekosten und Prangen sind immer besondere Haverei (`fiktion_707`).
* **Befund:** Der Nothafen wegen Ausbesserung ohne feststehende gemeinsame Gefahr bleibt offen (`nothafen_706`).

## Nicht modelliert

* Die Verteilung der Anteile (§§ 716 ff) und der Kurswert.
* Die Beschränkung der Haftung des Reeders nach § 486, auf die § 702 Abs 3 mit ‚nach Maßgabe der §§ 485, 486‘ verweist: Gerechnet ist nur die Zurechnung nach § 485.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 700 bis 703, 706, 707 UGB (Seehandel: große und besondere Haverei, Verteilung, Verschulden) | `grundtatbestand_700_gdw`, `strandung_706_gdw`, `nothafen_706`, `fiktion_707`, `verteilung_703_gdw`

namespace AustrianLawLean.UGB.HavereiEinordnung

open AustrianLawLean.Grundlagen.Wertung

/-- Die Einordnung. -/
inductive Einordnung where
  /-- Große Haverei. -/
  | grosse
  /-- Besondere Haverei. -/
  | besondere
  /-- Keine große Haverei; ob eine besondere vorliegt, sagt der Text nicht. -/
  | nichtGrosse
  /-- Weder noch nach diesen Regeln (Kosten nach § 621). -/
  | nichtErfasst
  /-- Nicht zu entscheiden. -/
  | offen
  deriving DecidableEq, Repr

/-- Aus dem Stand einer Voraussetzung die Einordnung als große Haverei. -/
def alsGrosse (w : Wertung) : Einordnung :=
  match w with
  | .ja => .grosse
  | .nein => .nichtGrosse
  | .offen => .offen

/-- Die Kostenarten des Nothafens (§ 706 Z 4 Satz 2). -/
inductive Nothafenkosten where
  /-- Kosten des Einlaufens und Auslaufens. -/
  | einUndAuslaufen
  /-- Die das Schiff selbst treffenden Aufenthaltskosten. -/
  | aufenthaltSchiff
  /-- Heuer und Kost der Besatzung während des Aufenthalts. -/
  | heuerUndKost
  /-- Auslagen für die Unterbringung der Besatzung am Lande, solange sie nicht an Bord bleiben kann. -/
  | unterbringungAmLand (besatzungNichtAnBord : Wertung)
  /-- Verbringen der Ladung von und an Bord, wenn sie wegen des Grundes des Einlaufens gelöscht werden muss. -/
  | verbringenDerLadung (loeschenWegenDesGrundes : Wertung)
  /-- Aufbewahrung der Ladung am Lande bis zur möglichen Wiedereinbringung, bei notwendiger Löschung. -/
  | aufbewahrungDerLadung (loeschenWegenDesGrundes : Wertung)
  deriving DecidableEq, Repr

/-- Die Posten bei Strandung (§ 706 Z 3). -/
inductive Strandungsposten where
  /-- Die durch die Strandung veranlassten Schäden. -/
  | strandungsschaden
  /-- Die auf die Abbringung verwendeten Kosten. -/
  | abbringungskosten
  /-- Schäden, die zur Abbringung dem Schiff oder der Ladung absichtlich zugefügt wurden. -/
  | absichtlicherSchadenZurAbbringung
  /-- Sonstige Schäden aus der Abbringung. -/
  | schadenDurchAbbringung
  deriving DecidableEq, Repr

/-- Die Kosten und Verluste der Geldbeschaffung (§ 706 Z 7 Satz 3, ‚insbesondere‘). -/
inductive Geldposten where
  /-- Verlust an den während der Reise verkauften Gütern. -/
  | verkaufsverlust
  /-- Bodmereiprämie, wenn das Geld durch Bodmerei aufgenommen wird. -/
  | bodmereipraemie (durchBodmerei : Wertung)
  /-- Versicherungsprämie für das aufgewendete Geld, wenn dies nicht der Fall ist. -/
  | versicherungspraemie (durchBodmerei : Wertung)
  /-- Ermittlung der Schäden und Aufmachung der Dispache. -/
  | ermittlungUndDispache
  /-- Ein anderer Verlust oder andere Kosten. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- Die Posten der Verteidigung (§ 706 Z 5 Satz 2). -/
inductive Verteidigungsposten where
  /-- Die dem Schiff oder der Ladung zugefügten Beschädigungen. -/
  | beschaedigung
  /-- Der verbrauchte Schießbedarf. -/
  | schiessbedarf
  /-- Heilungs- und Begräbniskosten, falls eine Person der Schiffsbesatzung bei der Verteidigung verwundet oder getötet wird. -/
  | heilungUndBegraebnis (besatzungVerletztOderGetoetet : Wertung)
  /-- Die Belohnungen (§§ 553, 554 und §§ 49, 51 der Seemannsordnung), unter derselben Bedingung. -/
  | belohnung (besatzungVerletztOderGetoetet : Wertung)
  deriving DecidableEq, Repr

/-- Ein Schaden oder Kostenposten samt den Tatsachen, die der Text an ihn knüpft. `erfordernisse` sind die Erfordernisse der §§ 700, 702, 703, soweit die Nummer nichts Besonderes bestimmt. -/
inductive Posten where
  /-- § 700 Abs 1: Schäden, vorsätzlich vom Schiffer oder auf sein Geheiß zugefügt, zur Errettung von Schiff und Ladung aus gemeinsamer Gefahr (auch die durch solche Maßregeln ferner verursachten Schäden). -/
  | grundtatbestand (vorsaetzlichSchifferOderGeheiss zweckErrettungBeider gemeinsameGefahr : Wertung)
  /-- § 700 Abs 1: Kosten, die zu demselben Zweck aufgewendet werden (Errettung beider aus gemeinsamer Gefahr). -/
  | aufwendungen (zweckErrettungBeider gemeinsameGefahr : Wertung)
  /-- § 706 Z 1: über Bord werfen, Masten kappen, Taue oder Segel wegschneiden, Anker schlippen oder kappen, samt ferneren Schäden. -/
  | ueberBordOderKappen (erfordernisse : Wertung)
  /-- § 706 Z 2: Leichtern (Leichterlohn, Schäden beim Überladen und auf dem Leichter). -/
  | leichtern (imRegelmaessigenVerlauf erfordernisse : Wertung)
  /-- § 706 Z 3: Strandung; vorsätzlich zur Abwendung des Untergangs oder der Nehmung oder nicht. -/
  | strandung (vorsaetzlichZurRettung : Wertung) (posten : Strandungsposten) (erfordernisse : Wertung)
  /-- § 706 Z 4: Nothafen zur Vermeidung gemeinsamer Gefahr, ‚insbesondere‘ bei notwendiger Ausbesserung eines Reiseschadens. -/
  | nothafen (gemeinsameGefahr notwendigeAusbesserung : Wertung) (kosten : Nothafenkosten) (erfordernisse : Wertung)
  /-- § 706 Z 5: Verteidigung gegen Feinde oder Seeräuber (Beschädigungen, Schießbedarf, Heilung und Begräbnis eines Besatzungsmitglieds, Belohnungen). -/
  | verteidigung (posten : Verteidigungsposten) (erfordernisse : Wertung)
  /-- § 706 Z 6: Loskauf von Schiff und Ladung nach Anhaltung, samt Unterhalt und Auslösung der Geiseln. -/
  | loskauf (angehaltenDurchFeindeOderSeeraeuber schiffUndLadungLosgekauft erfordernisse : Wertung)
  /-- § 706 Z 7: Geldbeschaffung zur Deckung der großen Haverei während der Reise oder Auseinandersetzung unter den Beteiligten. -/
  | geld (ausBeschaffungOderAuseinandersetzung : Wertung) (posten : Geldposten) (erfordernisse : Wertung)
  /-- § 707 Z 1: Geldbeschaffung wegen einer besonderen Haverei. -/
  | geldWegenBesondererHaverei
  /-- § 707 Z 2: Reklamekosten. -/
  | reklamekosten
  /-- § 707 Z 3: durch Prangen verursachte Beschädigung. -/
  | prangen
  /-- § 701 Abs 1: durch einen Unfall verursachter Schaden oder Kosten, nicht zur großen Haverei gehörig; bei Kosten, ob sie unter § 621 fallen (bei Schäden `.nein`). -/
  | unfall (kostenUnterParagraph621 : Wertung)
  deriving DecidableEq, Repr

/-- § 700 Abs 1: der Grundtatbestand. -/
def grundtatbestand700 (vorsaetzlich zweck gefahr : Wertung) : Wertung :=
  Wertung.und vorsaetzlich (Wertung.und zweck gefahr)

/-- § 706 Z 5 Satz 2: Die Bedingung des Verteidigungspostens: Heilungs- und Begräbniskosten und die Belohnungen nur bei verwundeter oder getöteter Person der Besatzung. -/
def verteidigungBedingung (p : Verteidigungsposten) : Wertung :=
  match p with
  | .heilungUndBegraebnis w | .belohnung w => w
  | .beschaedigung | .schiessbedarf => .ja

/-- Die Voraussetzungen der Strandung nach § 706 Z 3 Satz 1 bis 4: Vorsätzliche Rettungsstrandung trägt alle Posten; sonst die Abbringungskosten und die absichtlich zur Abbringung zugefügten Schäden, nicht die Strandungsschäden; sonstige Schäden aus der Abbringung bleiben dann offen. -/
def strandungEinordnung (vorsatz : Wertung) (p : Strandungsposten) (erf : Wertung) : Einordnung :=
  match p with
  | .abbringungskosten | .absichtlicherSchadenZurAbbringung => alsGrosse erf
  | .strandungsschaden => alsGrosse (Wertung.und vorsatz erf)
  | .schadenDurchAbbringung => alsGrosse (Wertung.und (Wertung.oder vorsatz .offen) erf)

/-- § 706 Z 4 Satz 1: Ist der Grund gegeben? Bei feststehender gemeinsamer Gefahr `ja`. Fehlt sie und ist auch keine Ausbesserung nötig, `nein`; steht die Gefahr nicht fest, die Ausbesserung aber oder die ist offen, `offen`, denn die Ausbesserung ist nur ein Beispiel innerhalb des Gefahrtatbestands. -/
def nothafenGrund (gemeinsameGefahr notwendigeAusbesserung : Wertung) : Wertung :=
  match gemeinsameGefahr, notwendigeAusbesserung with
  | .ja, _ => .ja
  | g, .nein => g
  | _, _ => .offen

/-- § 706 Z 4 Satz 2: Die Kostenarten mit ihren eigenen Bedingungen. -/
def nothafenBedingung (k : Nothafenkosten) : Wertung :=
  match k with
  | .einUndAuslaufen | .aufenthaltSchiff | .heuerUndKost => .ja
  | .unterbringungAmLand w => w
  | .verbringenDerLadung w => w
  | .aufbewahrungDerLadung w => w

/-- § 706 Z 7 Satz 3: Die Bedingung des Postens (Bodmereiprämie nur bei Bodmerei, Versicherungsprämie nur ohne); für andere Posten ‚insbesondere‘ (keine Zusatzbedingung außer der Grundregel). -/
def geldBedingung (p : Geldposten) : Wertung :=
  match p with
  | .bodmereipraemie w => match w with | .ja => .ja | _ => .offen
  | .versicherungspraemie w => match w with | .nein => .ja | _ => .offen
  | .verkaufsverlust | .ermittlungUndDispache | .sonstiger => .ja

/-- Die Einordnung eines Postens: § 706 namentlich, § 707 als besondere Haverei, § 700 als Grundtatbestand, § 701 als Auffangregel.

@key p700/abs1
@key p701/abs1
@key p706/t1/satz1
@key p706/z1/satz1
@key p706/z1/satz2
@key p706/z2/satz1
@key p706/z2/satz2
@key p706/z2/satz3
@key p706/z3/satz1
@key p706/z3/satz2
@key p706/z3/satz4
@key p706/z4/satz1
@key p706/z4/satz2
@key p706/z5/satz1
@key p706/z5/satz2
@key p706/z6/satz1
@key p706/z6/satz2
@key p706/z7/satz1
@key p706/z7/satz2
@key p706/z7/satz3
@key p707/t1/satz1
@key p707/z1
@key p707/z2
@key p707/z3 -/
def einordnen (p : Posten) : Einordnung :=
  match p with
  | .grundtatbestand a b c => alsGrosse (grundtatbestand700 a b c)
  | .aufwendungen b c => alsGrosse (Wertung.und b c)
  | .ueberBordOderKappen e => alsGrosse e
  | .leichtern regel e =>
    match regel with
    | .ja => .nichtGrosse
    | .nein => alsGrosse e
    | .offen => if e = .nein then .nichtGrosse else .offen
  | .strandung v q e => strandungEinordnung v q e
  | .nothafen g a k e => alsGrosse (Wertung.und (nothafenGrund g a) (Wertung.und (nothafenBedingung k) e))
  | .verteidigung q e => alsGrosse (Wertung.und (verteidigungBedingung q) e)
  | .loskauf a b e => alsGrosse (Wertung.und a (Wertung.und b e))
  | .geld a q e => alsGrosse (Wertung.und a (Wertung.und (geldBedingung q) e))
  | .geldWegenBesondererHaverei => .besondere
  | .reklamekosten => .besondere
  | .prangen => .besondere
  | .unfall k => match k with | .ja => .nichtErfasst | .nein => .besondere | .offen => .offen

/-- **Befund (§ 700 Abs 1):** Kosten zu dem Zweck brauchen keinen Vorsatz des Schiffers. -/
theorem aufwendungen_700_gdw (b c : Wertung) :
    einordnen (.aufwendungen b c) = .grosse ↔ b = .ja ∧ c = .ja := by
  cases b <;> cases c <;> decide

/-- **Befund (§ 700 Abs 1):** Große Haverei ist der Grundtatbestand genau bei Vorsatz (Schiffer oder Geheiß), Rettungszweck und gemeinsamer Gefahr. -/
theorem grundtatbestand_700_gdw (a b c : Wertung) :
    (einordnen (.grundtatbestand a b c) = .grosse ↔ a = .ja ∧ b = .ja ∧ c = .ja) ∧
      (einordnen (.grundtatbestand a b c) = .nichtGrosse ↔ a = .nein ∨ b = .nein ∨ c = .nein) := by
  cases a <;> cases b <;> cases c <;> decide

/-- **Befund (§ 706 Z 2 Satz 3):** Muss im regelmäßigen Verlauf der Reise geleichtert werden, ist es keine große Haverei, auch wenn die sonstigen Erfordernisse vorliegen. -/
theorem leichtern_706 (e : Wertung) :
    einordnen (.leichtern .ja e) = .nichtGrosse ∧ einordnen (.leichtern .nein .ja) = .grosse ∧ einordnen (.leichtern .offen .ja) = .offen := by
  cases e <;> decide

/-- Sonstige Geldposten brauchen keine Zusatzbedingung; beim offenen Lauf der Reise entscheiden die Erfordernisse beim Leichtern. -/
theorem geld_und_leichtern_706 :
    einordnen (.geld .ja .sonstiger .ja) = .grosse ∧ einordnen (.geld .ja .verkaufsverlust .ja) = .grosse ∧
      einordnen (.leichtern .offen .nein) = .nichtGrosse ∧ einordnen (.leichtern .offen .offen) = .offen := by decide

/-- **Befund (§ 706 Z 3):** Die Abbringungskosten und die absichtlichen Abbringungsschäden sind auch bei unfreiwilliger Strandung große Haverei; die Strandungsschäden nur bei vorsätzlicher Rettungsstrandung; ungewollte Schäden aus der Abbringung sind sonst offen. -/
theorem strandung_706_gdw (v : Wertung) :
    einordnen (.strandung v .abbringungskosten .ja) = .grosse ∧
      einordnen (.strandung v .absichtlicherSchadenZurAbbringung .ja) = .grosse ∧
      (einordnen (.strandung v .strandungsschaden .ja) = .grosse ↔ v = .ja) ∧
      (einordnen (.strandung v .schadenDurchAbbringung .ja) = .grosse ↔ v = .ja) ∧
      einordnen (.strandung .nein .schadenDurchAbbringung .ja) = .offen ∧
      einordnen (.strandung .nein .strandungsschaden .ja) = .nichtGrosse := by
  cases v <;> decide

/-- **Befund (§ 706 Z 4):** Die gemeinsame Gefahr trägt den Grund; Ausbesserung ohne sie bleibt offen; Unterbringung am Land und die Ladungskosten brauchen ihre eigene Bedingung; fehlen Gefahr und Ausbesserung, ist es keine große Haverei. -/
theorem nothafen_706 :
    einordnen (.nothafen .ja .nein .einUndAuslaufen .ja) = .grosse ∧
      einordnen (.nothafen .nein .ja .aufenthaltSchiff .ja) = .offen ∧
      einordnen (.nothafen .offen .ja .aufenthaltSchiff .ja) = .offen ∧
      einordnen (.nothafen .offen .nein .aufenthaltSchiff .ja) = .offen ∧
      einordnen (.nothafen .ja .offen .aufenthaltSchiff .ja) = .grosse ∧
      einordnen (.nothafen .nein .offen .aufenthaltSchiff .ja) = .offen ∧
      einordnen (.nothafen .nein .nein .heuerUndKost .ja) = .nichtGrosse ∧
      einordnen (.nothafen .ja .ja (.unterbringungAmLand .nein) .ja) = .nichtGrosse ∧
      einordnen (.nothafen .ja .ja (.verbringenDerLadung .ja) .ja) = .grosse ∧
      einordnen (.nothafen .ja .ja (.aufbewahrungDerLadung .offen) .ja) = .offen := by decide

/-- **Befund (§ 706 Z 5 bis 7):** Verteidigung, Loskauf und Geldbeschaffung brauchen ihre Lage; die Bodmereiprämie nur bei Bodmerei, die Versicherungsprämie nur ohne. -/
theorem faelle_706_z5_z7 :
    einordnen (.verteidigung .beschaedigung .ja) = .grosse ∧ einordnen (.verteidigung (.heilungUndBegraebnis .nein) .ja) = .nichtGrosse ∧
      einordnen (.verteidigung (.heilungUndBegraebnis .ja) .ja) = .grosse ∧ einordnen (.verteidigung (.belohnung .nein) .ja) = .nichtGrosse ∧
      einordnen (.verteidigung (.belohnung .ja) .ja) = .grosse ∧ einordnen (.verteidigung (.belohnung .offen) .ja) = .offen ∧
      einordnen (.loskauf .ja .ja .ja) = .grosse ∧
      einordnen (.loskauf .nein .ja .ja) = .nichtGrosse ∧ einordnen (.loskauf .ja .nein .ja) = .nichtGrosse ∧
      einordnen (.geld .ja (.bodmereipraemie .ja) .ja) = .grosse ∧ einordnen (.geld .ja (.bodmereipraemie .nein) .ja) = .offen ∧
      einordnen (.geld .ja (.versicherungspraemie .nein) .ja) = .grosse ∧ einordnen (.geld .ja (.versicherungspraemie .ja) .ja) = .offen ∧
      einordnen (.geld .nein .ermittlungUndDispache .ja) = .nichtGrosse ∧ einordnen (.ueberBordOderKappen .ja) = .grosse ∧
      einordnen (.ueberBordOderKappen .nein) = .nichtGrosse := by decide

/-- **Befund (§ 707):** Geld wegen besonderer Haverei, Reklamekosten und Prangen sind stets besondere Haverei, unabhängig von den Erfordernissen. -/
theorem fiktion_707 :
    einordnen .geldWegenBesondererHaverei = .besondere ∧ einordnen .reklamekosten = .besondere ∧ einordnen .prangen = .besondere := by
  decide

/-- **Befund (§ 701 Abs 1):** Ein Unfallschaden ist besondere Haverei; Kosten nach § 621 nicht. -/
theorem unfall_701 :
    einordnen (.unfall .nein) = .besondere ∧ einordnen (.unfall .ja) = .nichtErfasst ∧ einordnen (.unfall .offen) = .offen := by decide

/-! ## Träger, Verteilung und Verschulden -/

/-- Wer die Haverei trägt. -/
inductive Lastenverteilung where
  /-- Schiff, Fracht und Ladung gemeinschaftlich. -/
  | schiffFrachtLadungGemeinschaftlich
  /-- Die Eigentümer von Schiff und Ladung, jeder für sich allein. -/
  | jederFuerSich
  /-- Aus der Einordnung folgt nichts. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 700 Abs 2 und § 701 Abs 2.

@key p700/abs2
@key p701/abs2 -/
def lasten (e : Einordnung) : Lastenverteilung :=
  match e with
  | .grosse => .schiffFrachtLadungGemeinschaftlich
  | .besondere => .jederFuerSich
  | .nichtGrosse | .nichtErfasst | .offen => .nichtGeregelt

/-- **Befund:** Die Träger folgen der Einordnung. -/
theorem lasten_beispiele :
    lasten .grosse = .schiffFrachtLadungGemeinschaftlich ∧ lasten .besondere = .jederFuerSich ∧ lasten .nichtGrosse = .nichtGeregelt := by
  decide

/-- § 703 und § 706 Z 3 Satz 3: Tritt die Verteilung ein? Nur wenn Schiff und Ladung, jedes ganz oder teilweise, wirklich gerettet sind; `ja` heißt, dass diese Voraussetzungen nicht entgegenstehen (bei vorliegender großer Haverei). Nicht, wenn das zur Abwendung des Untergangs auf den Strand gesetzte Schiff nicht abgebracht oder reparaturunfähig ist.

@key p703/t1
@key p706/z3/satz3 -/
def verteilungTrittEin (schiffGerettet ladungGerettet strandungZurAbwendungDesUntergangs nichtAbgebrachtOderReparaturunfaehig : Wertung) :
    Wertung :=
  Wertung.und (Wertung.und schiffGerettet ladungGerettet)
    (Wertung.nicht (Wertung.und strandungZurAbwendungDesUntergangs nichtAbgebrachtOderReparaturunfaehig))

/-- **Befund (§ 703, § 706 Z 3 Satz 3):** Die Verteilung braucht Rettung beider und keine gescheiterte Rettungsstrandung. -/
theorem verteilung_703_gdw (s l a n : Wertung) :
    (verteilungTrittEin s l a n = .ja ↔ s = .ja ∧ l = .ja ∧ (a = .nein ∨ n = .nein)) ∧
      (s = .nein → verteilungTrittEin s l a n = .nein) := by
  cases s <;> cases l <;> cases a <;> cases n <;> decide

/-- Wer die Gefahr verschuldet hat. -/
inductive Schuld702 where
  /-- Ein Dritter. -/
  | dritter
  /-- Der betrachtete Beteiligte selbst. -/
  | beteiligterSelbst
  /-- Eine Person der Schiffsbesatzung (§ 702 Abs 3), mit den Voraussetzungen des § 485: in Ausführung der Dienstverrichtungen; gegenüber einem Ladungsbeteiligten außerdem, ob der Verfrachter das Verschulden zu vertreten hat (§ 485 Satz 2). -/
  | besatzung (inAusfuehrung : Wertung) (gegenueberLadungsbeteiligten : Bool) (verfrachterHatVerschuldenZuVertreten : Wertung)
  deriving DecidableEq, Repr

/-- Die Folgen eines Verschuldens. -/
structure Folgen702 where
  /-- Die Einordnung bleibt (§ 702 Abs 1). -/
  einordnung : Einordnung
  /-- Kann der betrachtete Beteiligte wegen seines Schadens Vergütung fordern? -/
  verguetungEigenerSchaden : Wertung
  /-- Ist er den Beitragspflichtigen für deren Verlust verantwortlich? -/
  ersatzpflicht : Wertung
  /-- Trägt der Reeder die Folgen nach § 485? Die Beschränkung nach § 486 ist nicht gerechnet. -/
  reederTraegt : Wertung
  deriving DecidableEq, Repr

/-- § 702 Abs 1 bis 3: Die Gefahr ist verschuldet; die Anwendung der großen Haverei bleibt. Der schuldige Beteiligte bekommt wegen seines Schadens keine Vergütung und haftet den Beitragspflichtigen; bei Verschulden der Besatzung trägt der Reeder die Folgen nach § 485 (Eingabe, ob er Reeder ist); die Haftungsbeschränkung nach § 486 ist nicht gerechnet.

@key p702/abs1
@key p702/abs2
@key p702/abs3 -/
def folgen702 (e : Einordnung) (s : Schuld702) (reeder : Wertung) : Folgen702 :=
  match s with
  | .dritter => ⟨e, .offen, .offen, .offen⟩
  | .beteiligterSelbst => ⟨e, .nein, .ja, .offen⟩
  | .besatzung a l v => ⟨e, .offen, .offen, AustrianLawLean.UGB.ReederReederei.verantwortlich reeder .ja .ja a l v⟩

/-- **Befund (§ 702 Abs 1 und 2):** Das Verschulden ändert die Einordnung nicht; der schuldige Beteiligte verliert die Vergütung. -/
theorem verschulden_702 (e : Einordnung) (s : Schuld702) (r : Wertung) :
    (folgen702 e s r).einordnung = e ∧ (folgen702 e .beteiligterSelbst r).verguetungEigenerSchaden = .nein ∧
      (folgen702 e .beteiligterSelbst r).ersatzpflicht = .ja ∧ (folgen702 e .dritter r).verguetungEigenerSchaden = .offen := by
  refine ⟨?_, rfl, rfl, rfl⟩
  cases s <;> rfl

/-- **Befund (§ 702):** Die Folgen für Dritte, den Beteiligten selbst und die Besatzung im Ganzen: offen ist, was der Absatz nicht sagt. -/
theorem folgen_702_werte :
    folgen702 .grosse .dritter .ja = ⟨.grosse, .offen, .offen, .offen⟩ ∧
      folgen702 .grosse .beteiligterSelbst .ja = ⟨.grosse, .nein, .ja, .offen⟩ ∧
      folgen702 .grosse (.besatzung .ja false .offen) .ja = ⟨.grosse, .offen, .offen, .ja⟩ := by decide

/-- **Befund (§ 702 Abs 3):** Beim Verschulden der Besatzung trägt der Reeder die Folgen nach § 485: in Ausführung der Dienstverrichtungen, gegenüber Ladungsbeteiligten nur, wenn er als Verfrachter das Verschulden zu vertreten hat. -/
theorem reeder_702 :
    (folgen702 .grosse (.besatzung .ja false .offen) .ja).reederTraegt = .ja ∧
      (folgen702 .grosse (.besatzung .ja true .offen) .ja).reederTraegt = .offen ∧
      (folgen702 .grosse (.besatzung .ja true .ja) .ja).reederTraegt = .ja ∧
      (folgen702 .grosse (.besatzung .nein false .offen) .ja).reederTraegt ≠ .ja := by decide

end AustrianLawLean.UGB.HavereiEinordnung
