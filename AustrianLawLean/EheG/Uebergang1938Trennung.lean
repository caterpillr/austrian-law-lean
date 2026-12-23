import AustrianLawLean.EheG.UnterhaltAndereGruende

/-!
# Übergang 1938: Trennung und Scheidung von Tisch und Bett (§§ 111 bis 117 EheG)

Diese Bestimmungen regeln, was mit Ehen geschah, die am 1. August 1938 getrennt oder von Tisch und Bett geschieden waren oder deren
Verfahren noch anhängig war. Heute haben sie praktisch keinen Anwendungsfall mehr; das Modell rechnet nur, was der Text als Regel
ausspricht. Gilt seit 1. August 1938 (§ 129, Modul `EheG.Uebergang1938Gueltigkeit`).

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, EheG (Gesetzesnummer `10001871`): § 111 (`NOR12024852`), § 112
(`NOR12024853`), § 113 (`NOR12024854`), § 114 (`NOR12024855`), § 115 (`NOR12024856`), § 116 (`NOR12024857`), § 117
(`NOR12024858`).

Zitate:
* **§ 111 Abs 1 EheG:** „Für die Leistung des Unterhalts getrennter Ehegatten gelten, wenn darüber nichts vereinbart worden ist, für die Zukunft die Vorschriften dieses Gesetzes über den Unterhalt geschiedener Ehegatten. Dabei ist der im Trennungsurteil enthaltene Schuldausspruch zugrunde zu legen. Die bezeichneten Vorschriften gelten nicht, wenn beide Ehegatten für schuldig erklärt sind. Sind beide Ehegatten für schuldlos erklärt und wurde das Trennungsverfahren auf Antrag beider Ehegatten eingeleitet, so hat ein Ehegatte dem anderen Unterhalt zu gewähren, wenn und soweit dies mit Rücksicht auf die Bedürfnisse und die Vermögens- und Erwerbsverhältnisse der geschiedenen Ehegatten und der nach § 71 unterhaltspflichtigen Verwandten der Billigkeit entspricht. § 67 Abs. 1 Satz 2 und Abs. 2 ist entsprechend anzuwenden. Ein vor Inkrafttreten dieses Gesetzes ergangenes Urteil steht einer neuen Regelung des Unterhalts nicht entgegen.“
* **§ 111 Abs 2 EheG:** „Die Vorschriften des Abs. 1 gelten auch für vollstreckbar erklärte kirchliche Verfügungen über die Nachsicht von einer nicht vollzogenen Ehe. Ist eine Entscheidung über das Verschulden noch nicht gefällt worden, so steht sie den Gerichten zu, die über vermögensrechtliche Ansprüche zu entscheiden haben.“
* **§ 113 EheG:** „Die Fristen des § 57 enden frühestens sechs Monate, die Fristen des § 58 frühestens ein Jahr nach Inkrafttreten dieses Gesetzes.“
* **§ 114 EheG:** „Die Wirkung der Scheidung einer Ehe von Tisch und Bett wird durch das Inkrafttreten dieses Gesetzes nicht berührt. Der Scheidung der Ehe von Tisch und Bett steht die Trennung der Ehe von Tisch und Bett nach dem bisherigen burgenländischen Eherecht gleich.“
* **§ 115 Abs 1 EheG:** „Jeder Ehegatte einer von Tisch und Bett geschiedenen Ehe kann den Antrag stellen, daß die Scheidung der Ehe im Sinne dieses Gesetzes ausgesprochen werde. Zuständig ist das Bezirksgericht, in dessen Sprengel einer der Ehegatten seinen allgemeinen Gerichtsstand in Streitsachen im Lande Österreich hat, wenn es an einem solchen fehlt, das Bezirksgericht Innere Stadt in Wien. Eine Klage auf Scheidung der Ehe nach den Vorschriften dieses Gesetzes ist ausgeschlossen.“
* **§ 115 Abs 2 EheG:** „Über den Antrag ist nach den Vorschriften des Verfahrens außer Streitsachen zu verhandeln und zu entscheiden. Dem Antrag ist stattzugeben, wenn feststeht, daß die Ehegatten sich nicht wieder vereinigt haben. Eine Prüfung des Verschuldens findet nicht statt. Der stattgebende Beschluß steht einem Scheidungsurteil im Sinne diese Gesetzes gleich.“
* **§ 115 Abs 3 EheG:** „In Ansehung der Vermögensverhältnisse bleibt es bei der anläßlich der Scheidung von Tisch und Bett getroffenen Regelung. Jedoch gelten für die Leistung des Unterhalts der nicht einverständlich von Tisch und Bett geschiedenen Ehegatten, wenn darüber nichts vereinbart worden ist, für die Zukunft die Vorschriften dieses Gesetzes. Dabei ist der im Scheidungsurteil enthaltene Schuldausspruch zugrunde zu legen. Ein vor Inkrafttreten dieses Gesetzes ergangenes Urteil steht einer neuen Regelung des Unterhalts nicht entgegen.“
* **§ 115 Abs 4 EheG:** „Der nicht aus seinem Verschulden von Tisch und Bett geschiedene Ehegatte behält das gesetzliche Erbrecht. Dem Ehegatten aus einer späteren Ehe steht es nur zu, wenn ein Ehegatte aus der früheren Ehe nicht vorhanden oder wenn er nicht erbberechtigt ist.“
* **§ 115 Abs 5 EheG:** „An einem kraft Gesetzes, Satzung oder Vertrags einem Ehegatten zustehenden Anspruch (Anwartschaft) auf einen Versorgunsgenuß wird nichts geändert. Ein Verzicht auf den Versorgungsgenuß ist wirksam, wenn er dem eigenen Ehegatten oder dessen Ehegatten aus der späteren Ehe oder der Stelle gegenüber erklärt worden ist, die zur Anweisung der Dienst- und Ruhebezüge des eigenen Ehegatten berufen ist; einer ausdrücklichen Annahme des Verzichts bedarf es nicht.“
* **§ 116 EheG:** „Die Feststellung eines Ehebruchs in einem Urteil auf Scheidung der Ehe von Tisch und Bett hat die gleiche Wirkung wie nach § 9 die Feststellung eines Ehebruchs in einem Scheidungsurteil.“
* **§ 117 Abs 1 EheG:** „Anhängige Verfahren wegen nicht einverständlicher Scheidung der Ehe von Tisch und Bett sind als Verfahren wegen Scheidung der Ehe nach den Vorschriften dieses Gesetzes fortzusetzen, wenn das Begehren danach geändert wird. Ein neuer Scheidungsgrund im Sinne dieses Gesetzes kann noch geltend gemacht werden. Beides ist auch noch im Rechtsmittelverfahren zulässig. Andernfalls ist die Klage abzuweisen.“
* **§ 117 Abs 2 EheG:** „Anhängige Anträge auf einverständliche Scheidung einer Ehe von Tisch und Bett sind abzuweisen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 23. Dezember 2026 (Justiz): § 111: 2 Treffer, § 112: 2, § 113: 0, § 114: 1, § 115: 28, § 116 und § 117: 0. Alle
Rechtssätze sind gelesen. VwGH und VfGH nicht abgefragt. Sie stammen aus den Jahren 1938 bis 2001.
* § 111, OGH **RS0057782** (`ECLI:AT:OGH0002:1963:RS0057782`): »Ob die Unterhaltsgewährung im Sinne des § 111 Abs 1 EheG der Billigkeit entspricht, ist eine Frage der Bemessung (Judikat 60 neu).« Einordnung: Teil des Billigkeitsbetrags in `betrag111`.
* § 111, OGH **RS0057787** (`ECLI:AT:OGH0002:1962:RS0057787`): »Diese Vorschrift gilt auch für Judenehen, die nach § 134 ABGB einverständlich getrennt wurden.« Einordnung: ‚getrennt‘ umfasst diese Fälle (`unterhalt111`).
* § 115 Abs 2, OGH **RS0057800** (`ECLI:AT:OGH0002:1952:RS0057800`): »Gelingt dem Antragsteller der Beweis der erfolgen Scheidung von Tisch und Bett nicht einwandfrei, ist sein Antrag abzuweisen.« Einordnung: in `antrag115`.
* § 115 Abs 2, OGH **RS0057820** (`ECLI:AT:OGH0002:1939:RS0057820`): »Von einer Wiedervereinigung geschiedener Ehegatten nach § 110 ABGB kann nur dann gesprochen werden, wenn die Ehegatten in der Absicht, die eheliche Gemeinschaft wieder dauernd herzustellen, nicht nur den geschlechtlichen Verkehr sondern auch die eheliche Gemeinschaft in wirtschaftlicher Beziehung wieder aufgenommen haben.« Einordnung: Maßstab für die Feststellung, ob sich die Ehegatten nicht wieder vereinigt haben.
* § 115, OGH **RS0046647** (`ECLI:AT:OGH0002:1939:RS0046647`): »§ 115 EheG ist auf Ausländer nicht anwendbar (wohl aber der § 2 der 4. DVEheG).« Einordnung: in `antrag115`.
* § 115 Abs 4, OGH **RS0030824** (`ECLI:AT:OGH0002:1947:RS0030824`): »Das gesetzliche Erbrecht der nach § 115 Abs 4 EheG geschiedenen Ehegattin erlischt durch ihre Wiederverehelichung.« Einordnung: in `erbrecht115`.
* § 115 Abs 4, OGH **RS0030830** (`ECLI:AT:OGH0002:1956:RS0030830`): »Der nicht aus seinem Verschulden von Tisch und Bett geschiedene Ehegatte behält auch nach der Umwandlung der Scheidung in eine solche auf Grund des EheG gemäß § 115 EheG das gesetzliche Erbrecht. Er hat gegenüber dem Nachlaß des verstorbenen Gatten bis zu seiner Wiederverehelichung Anspruch auf den mangelnden anständigen Unterhalt.« Einordnung: stützt `erbrecht115`.
* § 115 Abs 4, OGH **RS0030834** (`ECLI:AT:OGH0002:1959:RS0030834`): »Der in § 115 Abs 4 EheG angeführte Fall der Nichterbberechtigung der geschiedenen Gattin umfaßt auch die Erbsentschlagung.« Einordnung: zählt bei der Erbberechtigung des früheren Ehegatten in `spaeterErbt115`.
* § 115 Abs 5, OGH **RS0057842** (`ECLI:AT:OGH0002:1952:RS0057842`): die Statuten einer Pensionskasse dürfen die geschiedene Gattin nachträglich schlechter stellen; **RS0023823** (`ECLI:AT:OGH0002:1952:RS0023823`): eine Vereinbarung, dass die zweite Gattin zugunsten der ersten auf die Witwenpension verzichtet, ist gültig. Einordnung: nicht gerechnet (Satzungs- und Vertragsrecht).
* § 112, **RS0057794** (`ECLI:AT:OGH0002:1971:RS0057794`), **RS0042987** (`ECLI:AT:OGH0002:1971:RS0042987`): zum früheren Abs 1 (Ehetrennungsverfahren am 1. August 1938); der geltende Text ist ‚gegenstandslos‘. Einordnung: nicht gerechnet.
* §§ 114, 115 übrige, **RS0105278** (`ECLI:AT:OGH0002:1953:RS0105278`, nur eine Fragestellung), **RS0005787**, **RS0009642**, **RS0105473**, **RS0015361**, **RS0053162**, **RS0057845**, **RS0047185**, **RS0047156**, **RS0057807**, **RS0057436**, **RS0057815**, **RS0057831**, **RS0009647**, **RS0105167**, **RS0105016**, **RS0104997**, **RS0105175**, **RS0057834**, **RS0057813**, **RS0057827**: Sicherung, Aufwertung, Anerkennung, Pensionsrecht, Erbrecht (auch §§ 758, 796 ABGB, RS0015361), Verfahren und Einzelfälle; nicht gerechnet. RS0057831 (Vereinbarungen aus der Zeit davor gelten weiter) steht bei §§ 121 und 127.

## Spannungen

### § 116 verweist auf § 9 in einer früheren Fassung

**Art:** Ergänzung
**Wortlaut:** § 116: „wie nach § 9 die Feststellung eines Ehebruchs in einem Scheidungsurteil“; § 9 in der geltenden Fassung regelt das Verbot der Mehrfachehe.
**Rechtsprechung:** keine verzeichnet.
**Modell:** nicht gerechnet. Es ist Übergangsrecht zu Urteilen vor 1938; die Verweisung meint die Fassung von 1938.

**Wortlautfragen:**
* § 113 nennt die Fristen des § 58, der durch StGBl. Nr. 31/1945 aufgehoben ist (siehe die Fehlerseite zu § 59 Abs 1); gerechnet wird § 113 nach seinem Wortlaut.
* § 115 Abs 2 Satz 4 („im Sinne diese Gesetzes“) und Abs 5 („Versorgunsgenuß“) stehen so im RIS.

## Annahmen

* ‚Inkrafttreten dieses Gesetzes‘ ist der 1. August 1938 (§ 129 Satz 1).
* Eine Frist, die ‚frühestens‘ zu einem Tag endet, rückt wegen freier Tage nicht (bloßer Zeitablauf).

## Nicht modelliert

Siehe die Stellen an den Definitionen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 111 bis 117 EheG (Unterhalt bei Trennung, Antrag auf Scheidung nach Scheidung von Tisch und Bett, anhängige Verfahren) | `ehegTrennungUnterhaltFaelle`, `ehegTischUndBettAntrag`, `ehegTischUndBettErbrecht`, `ehegFristenNachInkrafttreten`

namespace AustrianLawLean.EheG.Uebergang1938Trennung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 129 Satz 1: Tag des Inkrafttretens des Gesetzes. -/
def inkraft : Datum := ⟨1938, 8, 1⟩

/-- Wessen Schuld das Urteil ausspricht. -/
inductive Schuldlage where
  /-- Beide sind für schuldlos erklärt. -/
  | keiner
  /-- Ein Ehegatte ist schuldig. -/
  | einer
  /-- Beide sind für schuldig erklärt. -/
  | beide
  deriving DecidableEq, Repr

/-- Was für den künftigen Unterhalt gilt. -/
inductive UnterhaltsRegel where
  /-- Die Vereinbarung geht vor (die Regeln setzen ‚wenn darüber nichts vereinbart‘ voraus). -/
  | vereinbarung
  /-- Die Vorschriften über den Unterhalt geschiedener Ehegatten. -/
  | geschiedenenRecht
  /-- Unterhalt, wenn und soweit er der Billigkeit entspricht. -/
  | billigkeit
  /-- Die bezeichneten Vorschriften gelten nicht. -/
  | keineAnwendung
  /-- Für diesen Fall regelt die Stelle nichts. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 111 Abs 1: Was gilt für den künftigen Unterhalt getrennter Ehegatten (auch nach Abs 2 für kirchliche Nachsicht von der
    nicht vollzogenen Ehe)? Der Schuldausspruch ist der des Trennungsurteils (Satz 2); ‚auf Antrag beider‘ meint die Einleitung
    des Trennungsverfahrens.
    * @key 10001871/p111/abs1/satz1
    * @key 10001871/p111/abs1/satz2
    * @key 10001871/p111/abs1/satz3
    * @key 10001871/p111/abs2/satz1 -/
def unterhalt111 (vereinbart : Bool) (s : Schuldlage) (antragBeider : Bool) : UnterhaltsRegel :=
  if vereinbart then .vereinbarung
  else match s with
    | .beide => .keineAnwendung
    | .keiner => if antragBeider then .billigkeit else .geschiedenenRecht
    | .einer => .geschiedenenRecht

/-- § 111 Abs 1 Satz 4 und 5: Der Betrag nach Billigkeit (Monatsbetrag in Cent); § 67 Abs 2 gilt entsprechend
    (`UnterhaltBemessung.billigBefreit`, wie bei §§ 69 und 69a; § 69a Abs 2 selbst gilt hier nicht). `none`: nicht der Billigkeitsfall oder unbekannt.
    Die Angehörigen nach § 67 Abs 1 Satz 2 sind im Billigkeitsbetrag zu berücksichtigen.
    * @key 10001871/p111/abs1/satz4
    * @key 10001871/p111/abs1/satz5 -/
def betrag111 (r : UnterhaltsRegel) (billig : Option Nat) (gefaehrdet stamm : Wertung) : Option Nat :=
  if r = .billigkeit then
    UnterhaltBemessung.billigBefreit billig gefaehrdet stamm
  else none

/-- § 111 Abs 1 Satz 6 und § 115 Abs 3 Satz 4: Hindert ein vor dem 1. August 1938 ergangenes Urteil eine neue Regelung? Nein;
    über spätere Urteile sagt die Stelle nichts.
    * @key 10001871/p111/abs1/satz6
    * @key 10001871/p115/abs3/satz4 -/
def altesUrteilHindert (urteil : Datum) : Option Bool :=
  if Datum.lt urteil inkraft then some false else none

/-- Die Gerichte, die § 111 Abs 2 nennt. -/
inductive Gericht where
  /-- Die Gerichte, die über vermögensrechtliche Ansprüche entscheiden. -/
  | vermoegensgericht
  deriving DecidableEq, Repr

/-- § 111 Abs 2 Satz 2: Wer entscheidet über das Verschulden, wenn das noch nicht geschehen ist?
    * @key 10001871/p111/abs2/satz2
    * @nicht-modelliert 10001871/p112/t1: Das RIS führt nur den Vermerk, die Bestimmung sei gegenstandslos. -/
def zustaendigVerschulden (entschieden : Bool) : Option Gericht :=
  if entschieden then none else some .vermoegensgericht

/-- Frühestes Ende: Die Frist läuft mindestens bis zum genannten Tag. -/
def fruehestensBis (ende mindest : Datum) : Datum :=
  if Datum.lt ende mindest then mindest else ende

/-- Welche Fristen § 113 nennt. -/
inductive Frist113 where
  /-- § 57 (Scheidungsklage). -/
  | p57
  /-- § 58 (seit 1945 aufgehoben). -/
  | p58
  deriving DecidableEq, Repr

/-- § 113: Ende einer Frist der §§ 57 und 58, frühestens sechs Monate (§ 57) oder ein Jahr (§ 58) nach dem Inkrafttreten.
    * @key 10001871/p113/t1 -/
def ende113 (f : Frist113) (ende : Datum) : Datum :=
  match f with
  | .p57 => fruehestensBis ende (inkraft.plusMonate 6)
  | .p58 => fruehestensBis ende (inkraft.plusJahre 1)

/-- Welche alte Entscheidung über die Trennung vorliegt. -/
inductive AlteEntscheidung where
  /-- Scheidung von Tisch und Bett. -/
  | scheidungTischUndBett
  /-- Trennung von Tisch und Bett nach dem burgenländischen Eherecht. -/
  | trennungBurgenland
  /-- Etwas anderes. -/
  | sonstige
  deriving DecidableEq, Repr

/-- § 114 Satz 2: Steht die Entscheidung der Scheidung von Tisch und Bett gleich? Über andere sagt die Stelle nichts.
    * @key 10001871/p114/t1/satz2
    * @nicht-modelliert 10001871/p114/t1/satz1: Bestandsschutz der früheren Wirkung, keine neue Rechtsfolge. -/
def stehtTischUndBettGleich : AlteEntscheidung → Wertung
  | .scheidungTischUndBett => .ja
  | .trennungBurgenland => .ja
  | .sonstige => .offen

/-- § 115 Abs 1 und 2: Ist dem Antrag, die Scheidung im Sinne des Gesetzes auszusprechen, stattzugeben? Wer antragsberechtigt
    ist, prüft `antragsberechtigt115`; eine Prüfung des Verschuldens findet nicht statt (kein solcher Parameter). `bewiesen`: die
    Scheidung von Tisch und Bett (RS0057800); `nichtVereinigt`: es steht fest, dass die Ehegatten sich nicht wieder vereinigt
    haben (RS0057820). Steht das nicht fest, sagt der Wortlaut nichts Ausdrückliches (‚wenn‘): `offen`. Auf Ausländer ist die
    Bestimmung nach RS0046647 nicht anzuwenden.
    * @key 10001871/p115/abs2/satz2
    * @key 10001871/p115/abs2/satz3
    * @nicht-modelliert 10001871/p115/abs1/satz2: Gerichtsstand der Verfahren von 1938 (Bezirksgericht, sonst Innere Stadt).
    * @nicht-modelliert 10001871/p115/abs2/satz1: Verfahrensart (außer Streitsachen), keine Voraussetzung.
    * @nicht-modelliert 10001871/p115/abs2/satz4: Gleichstellung mit dem Scheidungsurteil; die Folgen regeln die übrigen Bestimmungen.
    * @nicht-modelliert 10001871/p115/abs2/satz5: Mitteilung an das Amt des Reichsstatthalters, Vollzug.
    * @nicht-modelliert 10001871/p115/abs2/satz6: Anmerkung im Eheregister, Vollzug. -/
def antrag115 (e : AlteEntscheidung) (auslaender bewiesen : Bool) (nichtVereinigt : Wertung) : Wertung :=
  if auslaender || stehtTischUndBettGleich e ≠ .ja || !bewiesen then .nein
  else match nichtVereinigt with
    | .ja => .ja
    | _ => .offen

/-- § 115 Abs 1 Satz 3: Ist eine Scheidungsklage nach dem Gesetz für die von Tisch und Bett geschiedene Ehe ausgeschlossen?
    * @key 10001871/p115/abs1/satz3 -/
def klageNach115 (e : AlteEntscheidung) : Option Bool :=
  if stehtTischUndBettGleich e = .ja then some false else none

/-- Wer nach § 115 den Antrag stellt. -/
inductive Person115 where
  /-- Ein Ehegatte der von Tisch und Bett geschiedenen Ehe. -/
  | ehegatte
  /-- Jemand anderer. -/
  | sonstige
  deriving DecidableEq, Repr

/-- § 115 Abs 1 Satz 1: Kann die Person den Antrag stellen? Jeder Ehegatte einer von Tisch und Bett geschiedenen Ehe (auch
    nach dem burgenländischen Recht, § 114 Satz 2); für andere und andere Entscheidungen sagt der Text nichts.
    * @key 10001871/p115/abs1/satz1 -/
def antragsberechtigt115 (e : AlteEntscheidung) (p : Person115) : Wertung :=
  if stehtTischUndBettGleich e = .ja && p == .ehegatte then .ja else .offen

/-- § 115 Abs 3: Für den künftigen Unterhalt der nicht einverständlich Geschiedenen gelten die Vorschriften des Gesetzes, wenn
    nichts vereinbart ist; über die einverständlich Geschiedenen sagt die Stelle nichts. Der Schuldausspruch ist der des
    Scheidungsurteils.
    * @key 10001871/p115/abs3/satz2
    * @key 10001871/p115/abs3/satz3
    * @nicht-modelliert 10001871/p115/abs3/satz1: Bestandsschutz der Vermögensregelung, keine neue Rechtsfolge. -/
def unterhalt115 (einverstaendlich vereinbart : Bool) : UnterhaltsRegel :=
  if einverstaendlich then .nichtGeregelt
  else if vereinbart then .vereinbarung
  else .geschiedenenRecht

/-- § 115 Abs 4 Satz 1: Behält der Ehegatte das gesetzliche Erbrecht? `ausVerschulden`: aus seinem Verschulden geschieden
    (dann sagt der Satz nichts); nach RS0030824 erlischt es mit der Wiederverehelichung.
    * @key 10001871/p115/abs4/satz1 -/
def erbrecht115 (ausVerschulden wiederverheiratet : Bool) : Wertung :=
  if wiederverheiratet then .nein
  else if ausVerschulden then .offen
  else .ja

/-- § 115 Abs 4 Satz 2: Steht dem Ehegatten aus der späteren Ehe das Erbrecht zu? ‚Nur, wenn‘ der Ehegatte aus der früheren
    Ehe fehlt oder nicht erbberechtigt ist (auch Erbsentschlagung, RS0030834); ist die Bedingung erfüllt, folgt daraus allein
    nichts.
    * @key 10001871/p115/abs4/satz2 -/
def spaeterErbt115 (fruehererVorhanden fruehererErbberechtigt : Bool) : Wertung :=
  if fruehererVorhanden && fruehererErbberechtigt then .nein else .offen

/-- Wem gegenüber der Verzicht erklärt wird. -/
inductive Adressat where
  /-- Der eigene Ehegatte. -/
  | eigenerEhegatte
  /-- Dessen Ehegatte aus der späteren Ehe. -/
  | spaetererEhegatte
  /-- Die Stelle, die die Dienst- und Ruhebezüge anweist. -/
  | anweisendeStelle
  /-- Jemand anderer. -/
  | sonstige
  deriving DecidableEq, Repr

/-- § 115 Abs 5 Satz 2: Ist der Verzicht auf den Versorgungsgenuss wirksam? Ja bei den drei genannten Adressaten, ohne
    Annahme; für andere sagt der Satz nichts.
    * @key 10001871/p115/abs5/satz2
    * @nicht-modelliert 10001871/p115/abs5/satz1: Bestandsschutz der Versorgungsansprüche, keine neue Rechtsfolge.
    * @nicht-modelliert 10001871/p116/t1: Verweist auf § 9 in der Fassung von 1938, der heute etwas anderes regelt (Spannung). -/
def verzichtWirksam : Adressat → Wertung
  | .sonstige => .offen
  | _ => .ja

/-- Wie ein anhängiges Verfahren zu erledigen ist. -/
inductive Erledigung where
  /-- Als Scheidungsverfahren nach dem Gesetz fortsetzen. -/
  | fortsetzen
  /-- Abweisen. -/
  | abweisen
  /-- Einstellen. -/
  | einstellen
  deriving DecidableEq, Repr

/-- § 117: Anhängige Verfahren auf Scheidung von Tisch und Bett. Einverständliche Anträge sind abzuweisen; nicht
    einverständliche werden fortgesetzt, wenn das Begehren geändert wird (auch im Rechtsmittelverfahren), sonst abgewiesen.
    * @key 10001871/p117/abs1/satz1
    * @key 10001871/p117/abs1/satz4
    * @key 10001871/p117/abs2
    * @nicht-modelliert 10001871/p117/abs1/satz2: Zulassung eines neuen Scheidungsgrundes, Verfahrensrecht ohne eigene Voraussetzung.
    * @nicht-modelliert 10001871/p117/abs1/satz3: Dasselbe auch im Rechtsmittelverfahren, Verfahrensrecht. -/
def anhaengig117 (einverstaendlich begehrenGeaendert : Bool) : Erledigung :=
  if einverstaendlich then .abweisen
  else if begehrenGeaendert then .fortsetzen
  else .abweisen

/-! ## Sätze -/

/-- § 111: Die vier Lagen und der Vorrang der Vereinbarung; der Billigkeitsbetrag wird nur im Billigkeitsfall gerechnet. -/
theorem ehegTrennungUnterhaltFaelle :
    unterhalt111 true .beide true = .vereinbarung ∧ unterhalt111 false .beide true = .keineAnwendung ∧
    unterhalt111 false .keiner true = .billigkeit ∧ unterhalt111 false .keiner false = .geschiedenenRecht ∧
    unterhalt111 false .einer true = .geschiedenenRecht ∧
    betrag111 .billigkeit (some 30000) .nein .nein = some 30000 ∧ betrag111 .billigkeit (some 30000) .ja .ja = some 0 ∧
    betrag111 .geschiedenenRecht (some 30000) .nein .nein = none ∧ betrag111 .billigkeit none .nein .nein = none := by decide

/-- Ein Urteil vom 31. Juli 1938 hindert die neue Regelung nicht, über eines vom 1. August sagt der Text nichts. -/
theorem ehegAltesUrteil :
    altesUrteilHindert ⟨1938, 7, 31⟩ = some false ∧ altesUrteilHindert ⟨1938, 8, 1⟩ = none := by decide

/-- § 111 Abs 2 Satz 2: Nur die noch offene Frage des Verschuldens geht an das Vermögensgericht. -/
theorem ehegVerschuldenNachholen :
    zustaendigVerschulden false = some .vermoegensgericht ∧ zustaendigVerschulden true = none := by decide

/-- § 113: Ein früheres Ende rückt auf den 1. Februar 1939 (§ 57) oder den 1. August 1939 (§ 58), ein späteres bleibt. -/
theorem ehegFristenNachInkrafttreten :
    ende113 .p57 ⟨1938, 9, 1⟩ = ⟨1939, 2, 1⟩ ∧ ende113 .p57 ⟨1939, 2, 1⟩ = ⟨1939, 2, 1⟩ ∧
    ende113 .p57 ⟨1939, 2, 2⟩ = ⟨1939, 2, 2⟩ ∧ ende113 .p58 ⟨1938, 9, 1⟩ = ⟨1939, 8, 1⟩ ∧
    ende113 .p58 ⟨1939, 8, 2⟩ = ⟨1939, 8, 2⟩ := by decide

/-- § 115: Ohne Beweis der Trennung, für Ausländer oder für eine andere Entscheidung wird abgewiesen; steht fest, dass sie
    sich nicht wieder vereinigt haben, wird stattgegeben, auch für das burgenländische Recht. -/
theorem ehegTischUndBettAntrag :
    antrag115 .scheidungTischUndBett false true .ja = .ja ∧ antrag115 .trennungBurgenland false true .ja = .ja ∧
    antrag115 .sonstige false true .ja = .nein ∧ antrag115 .scheidungTischUndBett true true .ja = .nein ∧
    antrag115 .scheidungTischUndBett false false .ja = .nein ∧ antrag115 .scheidungTischUndBett false true .offen = .offen ∧
    antrag115 .scheidungTischUndBett false true .nein = .offen ∧
    klageNach115 .scheidungTischUndBett = some false ∧ klageNach115 .trennungBurgenland = some false ∧
    klageNach115 .sonstige = none := by decide

/-- § 115 Abs 1: Berechtigt ist jeder Ehegatte der Ehe, die von Tisch und Bett geschieden (oder nach dem burgenländischen Recht
    getrennt) ist. -/
theorem ehegTischUndBettAntragsberechtigte :
    antragsberechtigt115 .scheidungTischUndBett .ehegatte = .ja ∧ antragsberechtigt115 .trennungBurgenland .ehegatte = .ja ∧
    antragsberechtigt115 .sonstige .ehegatte = .offen ∧ antragsberechtigt115 .scheidungTischUndBett .sonstige = .offen := by decide

/-- § 115 Abs 3: Ohne Vereinbarung gelten bei nicht einverständlicher Scheidung die Vorschriften des Gesetzes. -/
theorem ehegTischUndBettUnterhalt :
    unterhalt115 false false = .geschiedenenRecht ∧ unterhalt115 false true = .vereinbarung ∧
    unterhalt115 true false = .nichtGeregelt ∧ unterhalt115 true true = .nichtGeregelt := by decide

/-- § 115 Abs 4: Der nicht schuldige, nicht wiederverheiratete Ehegatte behält das Erbrecht, und dann hat der spätere nichts. -/
theorem ehegTischUndBettErbrecht :
    erbrecht115 false false = .ja ∧ erbrecht115 true false = .offen ∧ erbrecht115 false true = .nein ∧
    spaeterErbt115 true true = .nein ∧ spaeterErbt115 true false = .offen ∧ spaeterErbt115 false true = .offen := by decide

/-- § 115 Abs 5 Satz 2: Wirksam ist der Verzicht gegenüber allen drei genannten Adressaten. -/
theorem ehegVersorgungsverzicht :
    verzichtWirksam .eigenerEhegatte = .ja ∧ verzichtWirksam .spaetererEhegatte = .ja ∧
    verzichtWirksam .anweisendeStelle = .ja ∧ verzichtWirksam .sonstige = .offen := by decide

/-- § 117: Einverständliche Anträge werden abgewiesen, auch wenn das Begehren geändert wird. -/
theorem ehegAnhaengigeTrennung :
    anhaengig117 true true = .abweisen ∧ anhaengig117 false true = .fortsetzen ∧ anhaengig117 false false = .abweisen := by
  decide

end AustrianLawLean.EheG.Uebergang1938Trennung
