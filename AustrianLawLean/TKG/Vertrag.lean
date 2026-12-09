import AustrianLawLean.KSchG.Geltungsbereich
import AustrianLawLean.KSchG.Wiederkehrend
import AustrianLawLean.ElWG.Lieferung

/-!
# Telekom-Vertrag: Bindung, Kündigung, Änderung, Abschlagszahlung (§§ 129, 135 TKG 2021)

Fassung: RIS, geltende Fassung am 5. Dezember 2026, CC BY 4.0. Telekommunikationsgesetz 2021 (TKG 2021,
Gesetzesnummer 20011678): § 135 (`NOR40238593`), § 129 (`NOR40238587`). Für beide Bestimmungen ist
im RIS (Abfrage mit `--datum 2027-12-01`) keine andere, künftige Fassung kundgemacht.

Zitate:
* **§ 135 Abs 1 TKG 2021:** „Verträge zwischen Verbrauchern und Anbietern, die weder nummernunabhängige
  interpersonelle Kommunikationsdienste noch M2M-Übetragungsdienste erbringen, dürfen eine
  Mindestvertragsdauer von 24 Monaten nicht überschreiten. Jedem Verbraucher ist die Möglichkeit
  einzuräumen, je angebotenem Kommunikationsdienst einen Vertrag mit einer Mindestvertragsdauer von
  maximal zwölf Monaten abzuschließen.“
* **§ 135 Abs 4 TKG 2021:** „Die Abs. 1 bis 3, sowie 5 bis 7 gelten auch für Endnutzer, bei denen es sich
  um Kleinstunternehmen, kleine Unternehmen oder Organisationen ohne Gewinnerzielungsabsicht handelt,
  sofern diese nicht ausdrücklich auf die Anwendung dieser Bestimmungen verzichtet haben.“
* **§ 135 Abs 5 TKG 2021:** „Anbieter nach Abs. 1 müssen die Beendigung von Verträgen unter Einhaltung
  einer Kündigungsfrist von einem Monat ermöglichen. Die Vereinbarung einer Mindestvertragsdauer bleibt
  davon unberührt.“
* **§ 135 Abs 6 TKG 2021:** „Sofern bei Verträgen eine Mindestvertragsdauer oder eine automatische
  Verlängerung nach einer Befristung vereinbart ist, haben die Anbieter nach Abs. 1 die Endnutzer
  deutlich auf einem dauerhaften Datenträger über das Ende der vertraglichen Bindung sowie über die
  Möglichkeiten der Vertragskündigung zu informieren.“
* **§ 135 Abs 8 TKG 2021:** „Anbieter, die keine nummernunabhängigen interpersonellen
  Kommunikationsdienste erbringen, haben den Inhalt von nicht ausschließlich begünstigenden Änderungen
  von Allgemeinen Geschäftsbedingungen und Entgeltbestimmungen dem Endnutzer mindestens drei Monate vor
  Inkrafttreten der Änderung auf einem dauerhaften Datenträger mitzuteilen. Gleichzeitig ist der
  Endnutzer auf den Zeitpunkt des Inkrafttretens der Änderungen hinzuweisen sowie darauf, dass er
  berechtigt ist, den Vertrag bis zu diesem Zeitpunkt nach Maßgabe des Abs. 12 zu kündigen.“
* **§ 135 Abs 9 Satz 2 TKG 2021:** „Änderungen in den Allgemeinen Geschäftsbedingungen und
  Entgeltbestimmungen, die rein administrativer Natur sind oder auf Grund der Änderung der Rechtslage
  zwingend und unmittelbar erforderlich werden und die Endnutzer nicht ausschließlich begünstigen,
  berechtigen diesen nicht zur kostenlosen Kündigung des Vertrages nach Maßgabe des Abs. 12.“
* **§ 135 Abs 11 TKG 2021:** „Wechselt der Verbraucher seinen Wohnsitz, ist der Anbieter, der mit einem
  Verbraucher einen Vertrag über Kommunikationsdienste, der zumindest einen Internetzugangsdienst
  umfasst, geschlossen hat, verpflichtet, die vertraglich geschuldete Leistung an dem neuen Wohnsitz des
  Verbrauchers ohne Änderung der vereinbarten Vertragslaufzeit und der sonstigen Vertragsinhalte zu
  erbringen, soweit diese dort angeboten wird. Der Anbieter kann ein angemessenes Entgelt für den durch
  den Umzug entstandenen Aufwand verlangen, das jedoch nicht höher sein darf als das für die Aktivierung
  eines Neuanschlusses vorgesehene Entgelt. Wird die Leistung am neuen Wohnsitz nicht angeboten, ist der
  Verbraucher zur Kündigung nach Maßgabe des Abs. 12 unter Einhaltung einer Kündigungsfrist von zwei
  Monaten zum Ende eines Kalendermonats berechtigt.“
* **§ 135 Abs 12 TKG 2021:** „Ist ein Endnutzer berechtigt, einen Vertrag vor Ablauf einer vereinbarten
  Mindestvertragsdauer außerordentlich zu kündigen, dürfen Anbieter, soweit diese keinen
  nummernunabhängigen interpersonellen Kommunikationsdienst erbringen, nur dann eine Abschlagszahlung
  verlangen, wenn der Endnutzer sich entscheidet, ein allfällig überlassenes Endgerät zu behalten.“
* **§ 135 Abs 13 TKG 2021:** „Zur Berechnung der Abschlagszahlung ist als Ausgangswert 90 vH des
  Kaufpreises zum Zeitpunkt des Vertragsabschlusses minus der vom Endnutzer geleisteten Zahlungen in
  Form eines reduzierten Kaufpreises und allfällig geleisteter Ratenzahlungen heranzuziehen. Für den
  Zeitraum bis zum Ablauf des sechsten Monats der Vertragsdauer wird die Abschlagszahlung pauschal mit
  50 % des Ausgangswertes angenommen. Danach ist die pro Monat der Mindestvertragsdauer auszuweisende
  Abschlagszahlung nach diesem Wert reduziert um einen Abschreibungsbetrag zu bemessen. Der jeweilige
  Abschreibungsbetrag ist durch Division des Ausgangswerts durch die Anzahl der Monate der vereinbarten
  Mindestvertragsdauer multipliziert mit der Anzahl der Monate ab Vertragsabschluss bis zum
  Wirksamwerden der Kündigung zu ermitteln. […] Die Abschlagszahlung darf nicht höher sein als die noch
  ausstehenden monatlichen Entgelte bis zum Ende der Mindestvertragsdauer. Darüber hinaus dürfen keine
  Entgelte verlangt werden.“
* **§ 135 Abs 15 TKG 2021:** „Soweit M2M-Übertragungsdienste betroffen sind, kommen die in den Abs. 8 und
  12 genannten Rechte nur Endnutzern zugute, bei denen es sich um Verbraucher, Kleinstunternehmen, kleine
  Unternehmen oder Organisationen ohne Gewinnerzielungsabsicht handelt.“
* **§ 129 Abs 4 Satz 4 TKG 2021:** „Die Erteilung dieser Informationen stellt eine aufschiebende
  Bedingung für das Zustandekommen des Vertrages dar.“ (Satz 1 bis 3: Der Anbieter hat Verbrauchern
  klare und leicht lesbare Vertragszusammenfassungen nach dem Muster der Durchführungsverordnung (EU)
  2019/2243 bereitzustellen, vor Vertragsabschluss und kostenlos.)
* **§ 129 Abs 5 TKG 2021:** „Ist es aus objektiven technischen Gründen nicht möglich, die
  Vertragszusammenfassung vor Abschluss des Vertrages zur Verfügung zu stellen, hat dies anschließend
  ohne ungebührliche Verzögerung zu erfolgen. Der Vertrag wird wirksam, wenn der Verbraucher nach Erhalt
  der Vertragszusammenfassung sein Einverständnis bestätigt hat.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Zur Kernbestimmung § 135 TKG 2021 liefert das RIS keine Rechtsprechung: Abfragen
`ris.py judikatur "TKG 2021 §135"` beim OGH (Justiz) und beim VwGH, jeweils 0 Treffer. Zur
Vorgängerbestimmung § 25 TKG 2003 (Änderung der Vertragsbedingungen; Analogie, nicht zu § 135 TKG 2021
entschieden) gibt es OGH RS0132146 (`ECLI:AT:OGH0002:2018:RS0132146`): „§ 25 Abs 2 und 3 TKG 2003
räumt dem Telekommunikationsanbieter im Einklang mit Art 20 Abs 2 der Universaldienstrichtlinie ein
einseitiges gesetzliches Änderungsrecht zur Änderung von Allgemeinen Geschäftsbedingungen und
Entgeltbestimmungen ein.“ Ob das für § 135 Abs 8 TKG 2021 weiter so gilt, ist eine Lehrfrage; das
Modell nimmt es als Hintergrund und prüft nur die Fristen und das Kündigungsrecht.

## Befunde

* **Bindung länger als im Strom (`bindung_laenger_als_elwg`):** Eine Mindestvertragsdauer bis 24 Monate
  ist zulässig (Abs 1); beim Strom ist nach § 24 ElWG bei vereinbarter Bindung die ordentliche Kündigung
  (Frist zwei Wochen) spätestens zum Ende des ersten Vertragsjahres möglich. Zu jeder Mindestvertragsdauer
  zwischen 13 und 24 Monaten ist die Bindung im Telekom-Vertrag zulässig, im Stromvertrag kann der Kunde
  früher ordentlich kündigen (`ElWG.Lieferung.fruehesteKuendigungMonate`). Das vergleicht nur die
  ordentliche Kündigung, nicht andere Beendigungsrechte.
* **Frist von einem Monat, aber nicht vor Ende der Mindestdauer (`kuendigung_nie_vor_mindestdauer`,
  `kuendigung_nie_vor_fristablauf`):** Die früheste Beendigung ist das Maximum aus Ende der
  Mindestvertragsdauer und Kündigung plus einem Monat (Abs 5). Wäre § 15 KSchG anwendbar (Lehrfrage, ob
  ein Telekom-Vertrag Werkleistungen im Sinn von § 15 KSchG enthält; keine Rechtsprechung gefunden),
  wirkte die Kündigung dort nie früher als nach Abs 5 TKG, wenn die Mindestvertragsdauer höchstens
  zwölf Monate beträgt (`tkg_nie_spaeter_als_kschg15`).
* **Der Abschlag kann nach dem Wortlaut nach Monat sechs steigen (`abschlag_sprung_nach_monat_sechs`):**
  Bis zum sechsten Monat gilt pauschal die Hälfte des Ausgangswerts, danach Ausgangswert minus
  anteilige Abschreibung. Bei 24 Monaten Mindestvertragsdauer ist der Abschlag im siebenten Monat
  daher höher als im sechsten (Beispiel: Ausgangswert 720 Euro, 360 Euro im sechsten, 510 Euro im
  siebenten Monat, soweit die Restentgelte reichen). Das ist eine Lesart von Abs 13 („nach diesem Wert“ als
  Ausgangswert, nicht als die 50-Prozent-Pauschale); der Wortlaut ist nicht eindeutig, und es gibt keine
  Rechtsprechung, ob der Gesetzgeber das so wollte. Ab dem siebenten Monat sinkt der Abschlag mit
  jedem Monat (`abschlag_sinkt_nach_monat_sechs`). Die ErläutRV 1043 BlgNR XXVII. GP (S 51, „Zu § 135
  Abs. 12 und 13“) sagen nur, die Bestimmungen setzten Art. 105 Abs. 6 der Richtlinie (EU) 2018/1972 um und
  legten fest, „wie der zum Vertragszeitpunkt vereinbarte zeitanteilige Wert zu berechnen ist“; „Die
  Berechnung der Abschlagszahlung kann jedoch nicht zu einem negativen Ergebnis führen.“ Zu „nach diesem
  Wert“ äußern sie sich nicht. Art. 105 Abs. 6 UAbs. 2 der Richtlinie verbietet nur eine Entschädigung, die
  höher ist als „der zum Zeitpunkt des Vertragsabschlusses vereinbarte zeitanteilige Wert der Geräte oder
  als die bis Vertragsende anfallenden Restentgelte für den Dienst, je nachdem, welcher niedriger ist“.
  Das Beispiel (510 Euro im siebenten Monat = 720 · 17/24) liegt genau auf diesem Zeitanteilswert, die
  Lesart „Ausgangswert“ verstößt also nicht gegen die Obergrenze; die Lesart „Pauschale“ (150 Euro) bleibt
  darunter. Beide Lesarten sind damit mit der Richtlinie vereinbar; entschieden ist die Frage nicht. **Verwaltungsauffassung (keine Quelle für die Auslegung, bindet Gerichte nicht):** Die
  Regulierungsbehörde RTR beschreibt auf ihrer Seite „Berechnung der Abschlagszahlung“ (gelesen am
  6. 12. 2026, `rtr.at/TKP/…/abschlagszahlung.de.html`) die zweite Lesart: „Nach sechs Monaten: Die 50
  Prozent des Ausgangswertes werden nochmals um eine weitere Abschlagszahlung reduziert“, und „Die
  finale Abschlagszahlung ergibt sich wie folgt: Der in Punkt 2.a ermittelte Wert minus dem in Punkt 2.b
  ermittelten Wert.“ Das entspricht der Lesart „Pauschale“, nicht dem Modell. Das Beispieldokument der RTR
  (`Berechnung_Abschlagszahlung.pdf` auf derselben Seite) rechnet ebenso: Abschlagszahlung = 50 % des
  Ausgangswerts (AW2) minus Ausgangswert · Monate / Mindestvertragsdauer (AW3), bei AW2 < AW3 „keine AZ“.
  Eine Entscheidung eines
  Gerichts dazu gibt es weiter nicht (`ris.py judikatur "TKG 2021 §135"`, Justiz: 0 Treffer).
  Abgefragt (Issue #59, Stand 9. 12. 2026): RIS-Volltextsuche (OGD-API, Applikationen Justiz, Vwgh, Lvwg, Bvwg) mit
  „Abschlagszahlung“, „Endgerät“, „Mindestvertragsdauer“, „TKG 2021 §135“ (Norm-Feld): Justiz, Vwgh und Lvwg 0
  einschlägige Treffer; beim Bvwg nur eine Entscheidung zum TKG 2003 (W219 2164791-1, 26. 11. 2019, § 25d), nicht zu
  Abs 13. Websuchen („OGH § 135 Abs 13 TKG 2021 Abschlagszahlung“, „RTR Schlichtung Abschlagszahlung nach diesem
  Wert“, „EuGH Art 105 Abs 6 RL 2018/1972 zeitanteiliger Wert“) ergaben keine Entscheidung zu Abs 13 oder Art 105
  Abs 6. Die Streitschlichtungsberichte der RTR waren nicht abrufbar. Beide Lesarten stehen als Beispiel `abschlag_zwei_lesarten_monat_sieben`.
* **Obergrenze und Gerät (`abschlag_hoechstens_restentgelte`, `abschlag_ohne_endgeraet`):** Der Abschlag
  überschreitet nie die restlichen Monatsentgelte bis zum Ende der Mindestvertragsdauer, und ohne
  behaltenes Endgerät gibt es keinen (Abs 12 und 13).
* **Kündigung bei Entgelt- oder Bedingungsänderung (`kuendigung_bei_aenderung`):** Nicht ausschließlich
  begünstigende Änderungen berechtigen zur Kündigung nach Abs 12, ausgenommen rein administrative oder
  durch die Rechtslage zwingend erforderliche (Abs 9), und nicht bei nummernunabhängigen
  interpersonellen Diensten (Abs 8).

**Annahmen:** (1) Zeitpunkte sind ganze Monate seit Vertragsbeginn, Fristen werden als ganze Monate
gezählt (Kalenderfristen sind nicht modelliert). (2) Der Abschreibungsbetrag wird in ganzen Cent nach
unten gerundet (das Gesetz sagt nichts zur Rundung; der Abschlag fällt dadurch um bis zu einen Cent höher
aus, zugunsten des Anbieters); der Ausgangswert als 90 vH des Kaufpreises
ebenso. Ist der Ausgangswert negativ, ist er im Modell 0. (3) Verbraucher im Sinn des TKG ist nur eine natürliche Person (`natuerlichePerson`, § 4 Z 15 TKG).
(4) Ob ein Endnutzer Kleinstunternehmen,
kleines Unternehmen oder Organisation ohne Gewinnerzielungsabsicht ist, ist ein Parameter (Definitionen
im TKG, § 4, nicht modelliert).

## Nicht modelliert

* Inhalt und Form der Informationen (Abs 6 bis 7, 9: Verordnung der Regulierungsbehörde), der beste Tarif
  (Abs 7), Abweichungen zwischen tatsächlicher und vertraglicher Leistung (Abs 10), der Fall der
  Ratenzahlungsverträge für Anschlüsse (Abs 3), Übergangsrecht (Abs 14), der UVP und seine
  Veröffentlichung (Abs 16), die Tabelle im Vertrag (Abs 13 Satz 5 und 6), die Aufhebung der
  Nutzungsbeschränkung des Geräts (Abs 13 letzter Satz).
* Negative Anreize bei Kündigungsbedingungen (Abs 2) und die Rechtsfolgen einer unwirksamen
  Mindestvertragsdauer (Teilnichtigkeit, Geltungserhaltung).
* Das Aufsichtsverfahren (§ 184) und die Schlichtung (§ 205), Verwaltungsstrafen.
* Die Ausnahme für Kleinstunternehmen mit nummernunabhängigen interpersonellen Diensten (§ 127).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.TKG.Vertrag

open KSchG.Geltungsbereich

/-- Art des Kommunikationsdienstes, soweit § 135 danach unterscheidet. -/
inductive Dienst where
  /-- Weder nummernunabhängiger interpersoneller Kommunikationsdienst noch M2M-Übertragungsdienst
      (etwa Internetzugang, Mobilfunk): der Hauptfall des § 135 Abs 1. -/
  | sonstiger
  /-- Nummernunabhängiger interpersoneller Kommunikationsdienst (§ 135 Abs 1, 8, 12 nehmen ihn
      aus). -/
  | nummernunabhaengig
  /-- M2M-Übertragungsdienst (§ 135 Abs 1 nimmt ihn aus, Abs 15 beschränkt die Rechte). -/
  | m2m
  deriving DecidableEq, Repr

/-- Der Endnutzer eines Kommunikationsdienstes. -/
structure Endnutzer where
  /-- Die Partei im Sinn des KSchG (Verbraucher oder Unternehmer), § 135 Abs 1 verwendet den
      Verbraucherbegriff. -/
  partei : Partei := {}
  /-- § 4 Z 15 TKG 2021: Verbraucher ist nur eine natürliche Person (Verbraucher gemäß § 1 KSchG). Eine
      juristische Person, die nach dem KSchG Verbraucher wäre (etwa eine Eigentümergemeinschaft), ist
      im TKG kein Verbraucher. -/
  natuerlichePerson : Bool := true
  /-- § 135 Abs 4: Kleinstunternehmen, kleines Unternehmen oder Organisation ohne
      Gewinnerzielungsabsicht (Parameter). -/
  kleinbetrieb : Bool := false
  /-- § 135 Abs 4: Der Endnutzer hat ausdrücklich auf die Anwendung verzichtet. -/
  verzichtet : Bool := false
  deriving DecidableEq, Repr

/-- § 4 Z 15 TKG 2021: Verbraucher ist eine natürliche Person, die einen Kommunikationsdienst zu anderen
    als gewerblichen, geschäftlichen, handwerklichen oder beruflichen Zwecken nutzt (Verbraucher gemäß
    § 1 KSchG). -/
def verbraucherTkg (e : Endnutzer) : Bool := e.natuerlichePerson && istVerbraucher e.partei

/-- § 135 Abs 1 und 4: Geschützt ist der Verbraucher (§ 4 Z 15 TKG) und ein Kleinbetrieb, der nicht
    ausdrücklich verzichtet hat. -/
def geschuetzt (e : Endnutzer) : Bool :=
  verbraucherTkg e || (e.kleinbetrieb && !e.verzichtet)

/-- § 135 Abs 15: Bei M2M-Übertragungsdiensten kommen die Rechte nach Abs 8 und 12 nur Verbrauchern,
    Kleinstunternehmen, kleinen Unternehmen und Organisationen ohne Gewinnerzielungsabsicht zu; anders als
    in Abs 4 ist ein Verzicht dort nicht vorgesehen. -/
def geschuetztAbs15 (e : Endnutzer) : Bool := verbraucherTkg e || e.kleinbetrieb

/-- Ergebnis der Prüfung einer Mindestvertragsdauer. `absGreiftNicht` heißt: § 135 Abs 1 regelt
    diesen Fall nicht; das ist nicht „zulässig“ (andere Vorschriften, etwa § 879 ABGB, bleiben). -/
inductive Pruefung where
  /-- Höchstens 24 Monate: nach Abs 1 zulässig. -/
  | zulaessig
  /-- Mehr als 24 Monate: nach Abs 1 unzulässig. -/
  | unzulaessig
  /-- Abs 1 und 4 gelten für diesen Dienst oder diesen Endnutzer nicht. -/
  | absGreiftNicht
  deriving DecidableEq, Repr

/-- § 135 Abs 1 Satz 1 und Abs 4: Eine Mindestvertragsdauer von höchstens 24 Monaten ist zulässig,
    mehr ist es bei einem geschützten Endnutzer nicht; bei nummernunabhängigen interpersonellen
    Diensten und M2M gilt Abs 1 nicht. -/
def mindestdauer (d : Dienst) (e : Endnutzer) (monate : Nat) : Pruefung :=
  if d != .sonstiger || !geschuetzt e then .absGreiftNicht
  else if monate ≤ 24 then .zulaessig else .unzulaessig

/-- § 135 Abs 1 Satz 2: Dem Verbraucher ist je Dienst auch ein Vertrag mit höchstens zwölf Monaten
    Mindestvertragsdauer anzubieten. `angebote`: die angebotenen Mindestvertragsdauern in
    Monaten. -/
def kurzangebotVorhanden (angebote : List Nat) : Bool :=
  angebote.any fun m => decide (m ≤ 12)

/-- § 135 Abs 5 Satz 1: Kündigungsfrist von einem Monat. -/
def kuendigungsfristMonate : Nat := 1

/-- § 135 Abs 5: Früheste Beendigung (Monate seit Vertragsbeginn) bei Kündigung im Monat `erklaerung`
    und Mindestvertragsdauer `mindest`: nicht vor Ablauf der Kündigungsfrist von einem Monat und nicht
    vor Ende der Mindestvertragsdauer (Satz 2). -/
def fruehesteEnde (mindest erklaerung : Nat) : Nat :=
  max mindest (erklaerung + kuendigungsfristMonate)

/-- § 135 Abs 6: Die Informationspflicht über das Ende der Bindung besteht, wenn eine
    Mindestvertragsdauer oder eine automatische Verlängerung nach einer Befristung vereinbart ist. -/
def bindungsendeInfoPflicht (hatMindestdauer automatischeVerlaengerung : Bool) : Bool :=
  hatMindestdauer || automatischeVerlaengerung

/-- § 135 Abs 8 Satz 1: Mindestens drei Monate vor Inkrafttreten mitzuteilen. -/
def aenderungsfristMonate : Nat := 3

/-- § 135 Abs 8 Satz 1: Die Mitteilung kam rechtzeitig, wenn sie mindestens drei Monate vor
    Inkrafttreten erfolgte. -/
def mitteilungRechtzeitig (monateVorInkrafttreten : Nat) : Bool :=
  decide (aenderungsfristMonate ≤ monateVorInkrafttreten)

/-- § 135 Abs 8, 9 Satz 2, 15: Hat der Endnutzer bei einer Änderung der Allgemeinen
    Geschäftsbedingungen oder Entgeltbestimmungen das Recht zur Kündigung nach Maßgabe von Abs 12?
    Nicht bei nummernunabhängigen interpersonellen Diensten (Abs 8 gilt nur für andere Anbieter), nicht
    bei ausschließlich begünstigenden Änderungen und nicht bei rein administrativen oder durch die
    Rechtslage zwingend erforderlichen Änderungen (Abs 9 Satz 2); bei M2M nur für geschützte
    Endnutzer (Abs 15). -/
def kuendigungBeiAenderung (d : Dienst) (e : Endnutzer) (ausschliesslichBeguenstigend
    administrativOderRechtslage : Bool) : Bool :=
  d != .nummernunabhaengig && (d != .m2m || geschuetztAbs15 e) &&
    !ausschliesslichBeguenstigend && !administrativOderRechtslage

/-- Das überlassene Endgerät samt Preisen (§ 135 Abs 13), Beträge in Cent. -/
structure Endgeraet where
  /-- Kaufpreis zum Zeitpunkt des Vertragsabschlusses (unverbindlicher Verkaufspreis, Abs 16). -/
  kaufpreisCent : Nat
  /-- Vom Endnutzer geleistete Zahlungen in Form eines reduzierten Kaufpreises und geleisteter
      Ratenzahlungen. -/
  geleistetCent : Nat
  deriving DecidableEq, Repr

/-- § 135 Abs 13 Satz 1: Ausgangswert: 90 vH des Kaufpreises minus die geleisteten Zahlungen; ein
    negativer Wert gilt im Modell als 0 (Nat-Subtraktion), 90 vH werden nach unten gerundet. -/
def ausgangswert (g : Endgeraet) : Nat := g.kaufpreisCent * 90 / 100 - g.geleistetCent

/-- § 135 Abs 13 Satz 2 bis 4: Abschlagszahlung nach der Tabelle. `k`: Monate ab Vertragsabschluss bis
    zum Wirksamwerden der Kündigung. Bis zum Ablauf des sechsten Monats pauschal 50 % des
    Ausgangswerts, danach Ausgangswert minus Abschreibungsbetrag (Ausgangswert geteilt durch die
    Monate der Mindestvertragsdauer, mal `k`; im Modell mit Multiplikation vor der Division, ganze Cent
    nach unten gerundet). -/
def abschlagTabelle (a mindestdauer k : Nat) : Nat :=
  if k ≤ 6 then a / 2 else a - a * k / mindestdauer

/-- § 135 Abs 12 und 13: Die Abschlagszahlung bei außerordentlicher Kündigung vor Ablauf der
    Mindestvertragsdauer. Null bei nummernunabhängigen interpersonellen Diensten (Abs 12 gilt nicht)
    und wenn der Endnutzer das Endgerät nicht behält (Abs 12); sonst die Tabelle, höchstens die noch
    ausstehenden monatlichen Entgelte bis zum Ende der Mindestvertragsdauer (Abs 13 Satz 7). -/
def abschlag (d : Dienst) (behaeltGeraet : Bool) (g : Endgeraet)
    (mindestdauer k monatsentgeltCent : Nat) : Nat :=
  if d == .nummernunabhaengig || !behaeltGeraet then 0
  else min (abschlagTabelle (ausgangswert g) mindestdauer k)
        (monatsentgeltCent * (mindestdauer - k))

/-- Folge eines Umzugs des Verbrauchers (§ 135 Abs 11). -/
inductive Umzug where
  /-- Der Anbieter erbringt die Leistung am neuen Wohnsitz ohne Änderung der Vertragslaufzeit. -/
  | weiterErbringen
  /-- Der Verbraucher kann mit zwei Monaten Frist zum Ende eines Kalendermonats kündigen (nach
      Maßgabe von Abs 12). -/
  | kuendigungZweiMonate
  deriving DecidableEq, Repr

/-- § 135 Abs 11 Satz 1 und 3: Folge des Umzugs; `none`, wenn Abs 11 nicht gilt (kein Verbraucher oder
    Vertrag ohne Internetzugangsdienst). -/
def umzugFolge (e : Endnutzer) (internetzugang angebotenAmNeuenWohnsitz : Bool) : Option Umzug :=
  if verbraucherTkg e && internetzugang then
    some (if angebotenAmNeuenWohnsitz then .weiterErbringen else .kuendigungZweiMonate)
  else none

/-- § 135 Abs 11 Satz 2: Das Umzugsentgelt darf das Entgelt für die Aktivierung eines Neuanschlusses
    nicht übersteigen. Beträge in Cent. -/
def umzugsentgeltOk (verlangtCent neuanschlussCent : Nat) : Bool :=
  decide (verlangtCent ≤ neuanschlussCent)

/-- § 129 Abs 4 Satz 4, Abs 5: Die aufschiebende Bedingung für das Zustandekommen des Vertrags mit
    einem Verbraucher (außer M2M) ist erfüllt, wenn die Vertragszusammenfassung vor Vertragsabschluss
    erteilt wurde, oder, wenn das aus objektiven technischen Gründen unmöglich war, wenn der Verbraucher
    sie nach nachträglichem Erhalt bestätigt hat. `false` heißt: der Vertrag ist (noch) nicht
    zustande gekommen, nicht mehr. -/
def vertragszusammenfassungErfuellt (vorherErteilt technischUnmoeglich bestaetigt : Bool) : Bool :=
  vorherErteilt || (technischUnmoeglich && bestaetigt)

/-! ## Sätze -/

/-- Die Kündigung wirkt nie vor Ende der Mindestvertragsdauer (§ 135 Abs 5 Satz 2). -/
theorem kuendigung_nie_vor_mindestdauer (mindest e : Nat) : mindest ≤ fruehesteEnde mindest e := by
  unfold fruehesteEnde
  omega

/-- Die Kündigung wirkt nie vor Ablauf der Frist von einem Monat (§ 135 Abs 5 Satz 1). -/
theorem kuendigung_nie_vor_fristablauf (mindest e : Nat) : e + 1 ≤ fruehesteEnde mindest e := by
  unfold fruehesteEnde kuendigungsfristMonate
  omega

/-- Vergleich mit § 15 KSchG (hypothetisch, falls § 15 anwendbar wäre): Bei einer Mindestvertragsdauer
    von höchstens zwölf Monaten wirkt die Kündigung nach § 135 Abs 5 TKG nie später als nach der Regel
    des § 15 Abs 1 KSchG (Monat 12, zwei Monate Frist). -/
theorem tkg_nie_spaeter_als_kschg15 (mindest e : Nat) (h : mindest ≤ 12) :
    fruehesteEnde mindest e ≤ KSchG.Wiederkehrend.wirksamZum KSchG.Wiederkehrend.regelAbs1 e := by
  have := KSchG.Wiederkehrend.wirksam_nie_vor_fristablauf KSchG.Wiederkehrend.regelAbs1 e
  simp only [KSchG.Wiederkehrend.regelAbs1] at this ⊢
  unfold fruehesteEnde kuendigungsfristMonate
  omega

/-- Vergleich mit § 24 ElWG: Eine Mindestvertragsdauer von 13 bis 24 Monaten ist im Telekom-Vertrag
    zulässig, der Stromkunde ist bei gleicher Bindung nach spätestens zwölf Monaten frei. -/
theorem bindung_laenger_als_elwg (e : Endnutzer) (h : geschuetzt e = true) (m : Nat)
    (h1 : 12 < m) (h2 : m ≤ 24) :
    mindestdauer .sonstiger e m = .zulaessig ∧
      ElWG.Lieferung.fruehesteKuendigungMonate (some m) < m := by
  refine ⟨?_, ?_⟩
  · simp [mindestdauer, h]
    omega
  · simp [ElWG.Lieferung.fruehesteKuendigungMonate]
    omega

/-- Über 24 Monate ist die Mindestvertragsdauer gegenüber einem geschützten Endnutzer unzulässig. -/
theorem ueber_24_unzulaessig (e : Endnutzer) (h : geschuetzt e = true) (m : Nat) (hm : 24 < m) :
    mindestdauer .sonstiger e m = .unzulaessig := by
  simp [mindestdauer, h]
  omega

/-- Ohne behaltenes Endgerät gibt es keine Abschlagszahlung (§ 135 Abs 12). -/
theorem abschlag_ohne_endgeraet (d : Dienst) (g : Endgeraet) (m k e : Nat) :
    abschlag d false g m k e = 0 := by
  simp [abschlag]

/-- Der Abschlag übersteigt nie die noch ausstehenden monatlichen Entgelte (§ 135 Abs 13 Satz 7). -/
theorem abschlag_hoechstens_restentgelte (d : Dienst) (b : Bool) (g : Endgeraet) (m k e : Nat) :
    abschlag d b g m k e ≤ e * (m - k) := by
  unfold abschlag
  split
  · exact Nat.zero_le _
  · exact Nat.min_le_right _ _

/-- Der Abschlag übersteigt nie den Ausgangswert (§ 135 Abs 13). -/
theorem abschlag_hoechstens_ausgangswert (d : Dienst) (b : Bool) (g : Endgeraet) (m k e : Nat) :
    abschlag d b g m k e ≤ ausgangswert g := by
  unfold abschlag
  split
  · exact Nat.zero_le _
  · refine Nat.le_trans (Nat.min_le_left _ _) ?_
    unfold abschlagTabelle
    split
    · omega
    · exact Nat.sub_le _ _

/-- Nach Ende der Mindestvertragsdauer ist kein Abschlag mehr geschuldet (keine ausstehenden Entgelte,
    § 135 Abs 13 Satz 7). -/
theorem abschlag_nach_mindestdauer_null (d : Dienst) (b : Bool) (g : Endgeraet) (m k e : Nat)
    (h : m ≤ k) : abschlag d b g m k e = 0 := by
  unfold abschlag
  have : m - k = 0 := by omega
  simp [this]

/-- Ab dem siebenten Monat sinkt der Abschlag mit jedem weiteren Monat der Kündigung (§ 135 Abs 13). -/
theorem abschlag_sinkt_nach_monat_sechs (d : Dienst) (b : Bool) (g : Endgeraet) (m e k k' : Nat)
    (hk : 6 < k) (hkk : k ≤ k') : abschlag d b g m k' e ≤ abschlag d b g m k e := by
  unfold abschlag
  by_cases h : (d == Dienst.nummernunabhaengig || !b) = true
  · simp [h]
  · have h' : ¬ (d == Dienst.nummernunabhaengig || !b) = true := h
    simp only [h']
    have h6 : ¬ k ≤ 6 := by omega
    have h6' : ¬ k' ≤ 6 := by omega
    simp only [abschlagTabelle, h6, h6', ite_false]
    have h1 : ausgangswert g - ausgangswert g * k' / m ≤ ausgangswert g - ausgangswert g * k / m :=
      Nat.sub_le_sub_left (Nat.div_le_div_right (Nat.mul_le_mul_left _ hkk)) _
    have h2 : e * (m - k') ≤ e * (m - k) := Nat.mul_le_mul_left _ (by omega)
    exact Nat.le_min.mpr ⟨Nat.le_trans (Nat.min_le_left _ _) h1,
      Nat.le_trans (Nat.min_le_right _ _) h2⟩

/-- Nach dem Wortlaut kann der Abschlag im siebenten Monat über dem des sechsten liegen: Kaufpreis
    800 Euro (Ausgangswert 720 Euro), keine Zahlungen, 24 Monate Mindestvertragsdauer, 50 Euro
    Monatsentgelt: im sechsten Monat 360 Euro, im siebenten 510 Euro. -/
theorem abschlag_sprung_nach_monat_sechs :
    abschlag .sonstiger true ⟨80000, 0⟩ 24 6 5000 = 36000 ∧
    abschlag .sonstiger true ⟨80000, 0⟩ 24 7 5000 = 51000 := by
  decide

/-- Beide Lesarten von „nach diesem Wert“ im siebenten Monat eines 24-Monats-Vertrags mit Endgerät (Kaufpreis
    800 Euro, Ausgangswert 720 Euro, 50 Euro Monatsentgelt): Das Modell (Ausgangswert minus anteilige
    Abschreibung) ergibt 510 Euro; die Lesart der RTR (50 % des Ausgangswerts minus anteilige Abschreibung,
    hier von Hand gerechnet, nicht als Deklaration) ergäbe 360 − 210 = 150 Euro. Die Restentgelte (17 mal 50
    Euro = 850 Euro) begrenzen in beiden Fällen nicht. Entschieden ist die Frage nicht. -/
theorem abschlag_zwei_lesarten_monat_sieben :
    abschlag .sonstiger true ⟨80000, 0⟩ 24 7 5000 = 51000 ∧
    ausgangswert ⟨80000, 0⟩ / 2 - ausgangswert ⟨80000, 0⟩ * 7 / 24 = 15000 ∧
    5000 * (24 - 7) = 85000 := by
  decide

/-- Kündigung nach Änderung: nur bei nicht ausschließlich begünstigenden, nicht rein administrativen
    oder durch die Rechtslage zwingenden Änderungen, und nicht bei nummernunabhängigen
    interpersonellen Diensten. -/
theorem kuendigung_bei_aenderung (e : Endnutzer) :
    kuendigungBeiAenderung .sonstiger e false false = true ∧
    kuendigungBeiAenderung .sonstiger e true false = false ∧
    kuendigungBeiAenderung .sonstiger e false true = false ∧
    kuendigungBeiAenderung .nummernunabhaengig e false false = false := by
  simp [kuendigungBeiAenderung]

/-! ## Nicht-Leerheit: Beispiele -/

/-- Eine Verbraucherin. -/
def verbraucherin : Endnutzer := {}

/-- Ein Kleinunternehmen, das nicht verzichtet hat. -/
def kleinunternehmen : Endnutzer :=
  { partei := { dauerhafteOrganisation := true, geschaeftGehoertZumBetrieb := true },
    kleinbetrieb := true }

/-- Ein großes Unternehmen. -/
def grossunternehmen : Endnutzer :=
  { partei := { dauerhafteOrganisation := true, geschaeftGehoertZumBetrieb := true } }

example : geschuetzt verbraucherin = true := by decide
example : geschuetzt kleinunternehmen = true := by decide
example : geschuetzt { kleinunternehmen with verzichtet := true } = false := by decide
example : geschuetzt grossunternehmen = false := by decide

example : mindestdauer .sonstiger verbraucherin 24 = .zulaessig := by decide
example : mindestdauer .sonstiger verbraucherin 25 = .unzulaessig := by decide
example : mindestdauer .sonstiger kleinunternehmen 36 = .unzulaessig := by decide
example : mindestdauer .sonstiger grossunternehmen 36 = .absGreiftNicht := by decide
example : mindestdauer .nummernunabhaengig verbraucherin 36 = .absGreiftNicht := by decide
example : mindestdauer .m2m verbraucherin 36 = .absGreiftNicht := by decide

example : kurzangebotVorhanden [24, 12] = true := by decide
example : kurzangebotVorhanden [24, 18] = false := by decide

example : fruehesteEnde 24 3 = 24 := by decide
example : fruehesteEnde 24 30 = 31 := by decide
example : fruehesteEnde 0 5 = 6 := by decide

example : bindungsendeInfoPflicht true false = true := by decide
example : bindungsendeInfoPflicht false false = false := by decide

example : mitteilungRechtzeitig 3 = true := by decide
example : mitteilungRechtzeitig 2 = false := by decide

example : kuendigungBeiAenderung .m2m grossunternehmen false false = false := by decide
example : kuendigungBeiAenderung .m2m kleinunternehmen false false = true := by decide
/-- Abs 15 kennt keinen Verzicht (anders als Abs 4). -/
example : kuendigungBeiAenderung .m2m { kleinunternehmen with verzichtet := true } false false = true := by
  decide
/-- Eine juristische Person, die nach dem KSchG Verbraucher wäre, ist es im TKG nicht. -/
example : verbraucherTkg { natuerlichePerson := false } = false ∧ geschuetzt { natuerlichePerson := false } = false ∧
    umzugFolge { natuerlichePerson := false } true true = none := by decide

example : abschlag .sonstiger false ⟨80000, 0⟩ 24 6 5000 = 0 := by decide
example : abschlag .nummernunabhaengig true ⟨80000, 0⟩ 24 6 5000 = 0 := by decide
/-- Im 23. Monat von 24 gilt die Tabelle (30 Euro), die Restentgelte (50 Euro) begrenzen nicht. -/
example : abschlag .sonstiger true ⟨80000, 0⟩ 24 23 5000 = 3000 := by decide
/-- Mit 20 Euro Monatsentgelt begrenzen die Restentgelte den Abschlag auf 20 Euro. -/
example : abschlag .sonstiger true ⟨80000, 0⟩ 24 23 2000 = 2000 := by decide
example : abschlag .sonstiger true ⟨80000, 0⟩ 24 24 5000 = 0 := by decide
/-- Mit geleisteten Zahlungen von 200 Euro sinkt der Ausgangswert auf 520 Euro. -/
example : ausgangswert ⟨80000, 20000⟩ = 52000 := by decide
example : ausgangswert ⟨10000, 20000⟩ = 0 := by decide

example : umzugFolge verbraucherin true true = some .weiterErbringen := by decide
example : umzugFolge verbraucherin true false = some .kuendigungZweiMonate := by decide
example : umzugFolge verbraucherin false false = none := by decide
example : umzugFolge grossunternehmen true false = none := by decide
example : umzugsentgeltOk 4900 4900 = true := by decide
example : umzugsentgeltOk 5000 4900 = false := by decide

example : vertragszusammenfassungErfuellt true false false = true := by decide
example : vertragszusammenfassungErfuellt false true true = true := by decide
example : vertragszusammenfassungErfuellt false true false = false := by decide
example : vertragszusammenfassungErfuellt false false true = false := by decide

example : ElWG.Lieferung.fruehesteKuendigungMonate (some 24) = 12 := by decide

end AustrianLawLean.TKG.Vertrag
