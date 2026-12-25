import AustrianLawLean.IO.Sanierungsverfahren

/-!
# Der Schuldner führt sein Unternehmen im Sanierungsverfahren selbst weiter (§§ 169 bis 171, 173 bis 175 IO)

Fassung: RIS, Insolvenzordnung (Gesetzesnummer `10001736`), geltende Fassung am 24. Dezember 2026, CC BY 4.0. § 169 (`NOR40118003`), § 170 (`NOR40118004`), § 171 (`NOR40118005`), § 173 (`NOR40118007`), § 174 (`NOR40118008`), § 175 (`NOR40118009`); 2. COVID-19-JuBG § 7 (`NOR40222511`).

Benachbarte Bestimmungen, hier nur als Eingabe oder Rechengröße: Quote, Urkunden und Angaben im Antrag (§ 169 Abs 1) in `IO.Sanierung`, Aufgaben und Vorbehalte des Sanierungsverwalters (§§ 172, 176 bis 179) in `IO.Sanierungsverwalter`, Schließung des Unternehmens (§§ 114a, 115) in `IO.Unternehmensfortfuehrung`, Masseforderungen (§ 46).

* **§ 169:** Die Eigenverwaltung steht dem Schuldner zu, wenn er „vor dessen Eröffnung“ einen Plan mit mindestens 30 % in höchstens zwei Jahren, alle Urkunden und alle Angaben vorlegt. Fehlt etwas, bekommt er den Antrag „zur Verbesserung“ zurück.
* **§ 170:** Das Gericht entzieht sie, wenn Nachteile für die Gläubiger drohen, das Verfahren zum Konkurs wird, der Plan „nicht innerhalb von 90 Tagen nach Eröffnung des Verfahrens“ angenommen wurde oder der Schuldner es beantragt.
* **§ 171:** Der Schuldner darf alles tun, was zum „gewöhnlichen Unternehmensbetrieb“ gehört, solange der Sanierungsverwalter keinen Einspruch erhebt. Für anderes und für das Lösen von Verträgen nach §§ 21, 23 und 25 braucht er die Genehmigung.
* **§ 173:** In diesen Angelegenheiten führt er auch die Prozesse.
* **§ 174:** Was er erlaubterweise bestellt, ist Masseforderung.
* **§ 175:** Für sich darf er nur verbrauchen, was „zu einer bescheidenen Lebensführung für ihn und seine Familie unerlässlich ist“.

## Rechtsprechung

Abfrage am 24. Dezember 2026 nach Norm: Justiz zur IO § 169 2, § 171 1, §§ 170, 173, 174, 175 je 0; zur AO § 8 43, § 10 71 (nach dem Kurztext ausgewählt); VwGH zur IO je 0; VfGH § 169 2 (G 46/2022, Antrag unzulässig), sonst je 0. Dazu Suche in den Entscheidungstexten. Vorbild der Bestimmungen war die Ausgleichsordnung (AO), die bis 30. Juni 2010 galt; Rechtssätze dazu sind so gekennzeichnet. Im Volltext gelesen: 6 Ob 208/13a, 17 Ob 10/21a, 3 Ob 243/11y, 8 Ob 133/17t, 13 Os 118/22k, OLG Wien 6 R 142/24g, 6 R 56/25m, 3 R 179/25b, 6 R 221/26b.

* **OLG Wien 6 R 142/24g, RW0001095** (2024): Zwei Tage zur Verbesserung waren »deutlich zu kurz«. Nebenbei gesagt: Ohne Antrag eines Gläubigers darf das Gericht auch Zeit geben, um Urkunden erst zu erstellen, und zu verbessern sind auch inhaltliche Mängel. Zur Eigenverwaltung kam es nicht mehr, weil der Konkurs schon eröffnet war. Das Gericht prüft bei der Eröffnung nur formell.
* **OLG Wien 6 R 56/25m** (2025): Wer die Voraussetzungen erfüllt, hat einen »Rechtsanspruch auf die Eigenverwaltung«. Er muss sie vor der Eröffnung beantragen; nachträglich gibt es sie nicht.
* **OGH 6 Ob 208/13a, RS0129727** (2014): Der Rücktritt von einem noch offenen Vertrag braucht die Genehmigung, der Eintritt nicht, wenn er zum gewöhnlichen Betrieb gehört. Erklären muss beides der Schuldner.
* **OLG Wien 3 R 179/25b** (2026): Ein Darlehen aufzunehmen gehört nicht zum gewöhnlichen Betrieb. Fehlt die Genehmigung, ist es nur gegenüber den Gläubigern dieses Verfahrens unwirksam, und nur bis zur Aufhebung.
* **OGH RS0051572** (zur AO): Der Schuldner muss nicht vor jedem gewöhnlichen Geschäft nachfragen. Der Einspruch muss »vor Vornahme der Handlung zugekommen sein«. Ob der Dritte Bescheid wusste, richtet sich nach diesem Zeitpunkt.
* **OGH RS0051564, RS0051568** (zur AO): Schuldner und Vertragspartner können sich auf die Unwirksamkeit nicht berufen.
* **OGH 17 Ob 10/21a, RS0133903** (2022): Auch bei Eigenverwaltung werden anhängige Prozesse durch die Eröffnung unterbrochen.
* **OGH 3 Ob 243/11y** (2012): In Angelegenheiten der Eigenverwaltung ist dem Schuldner zuzustellen, nicht dem Sanierungsverwalter.
* **OGH 13 Os 118/22k** (2023): Bei Eigenverwaltung bleibt der Geschäftsführer für die Steuererklärungen verantwortlich.

**Materialien** (Auslegungshilfe): ErläutRV 612 BlgNR XXIV. GP 30 bis 32. ‚Bei Eröffnung des Verfahrens ist dem Gericht jedoch nur eine formelle Prüfung über das Vorliegen der Voraussetzungen möglich.‘ (S 33)

## Befunde

* **Die Eigenverwaltung gibt es am Anfang oder gar nicht** (`io_eigenverwaltung_antrag`).
* **Ein Einspruch im Nachhinein ändert nichts** (`io_eigenverwaltung_handlung`).
* **Wer mit dem Schuldner abschließt, ist geschützt, solange er nichts wissen musste** (`io_eigenverwaltung_unwirksam`).
* **Mit der Entziehung ist die Sanierung nicht gescheitert** (`io_eigenverwaltung_90_tage`): Über den Plan wird weiter abgestimmt, nur führt jetzt ein Masseverwalter das Unternehmen.

## Auslegung

* **90 Tage** (§ 170 Abs 1 Z 3): Das Gesetz sagt nicht, ob der Tag der Bekanntmachung mitzählt und ob ein freier Tag am Ende die Frist verschiebt. Das Modell nimmt als frühestes Ende 90 Tage nach der Bekanntmachung und als spätestes 90 Tage nach dem Folgetag samt Verschiebung; dazwischen `offen`.
* **Was der Dritte wissen musste** (§ 171 Abs 3): zweierlei, nämlich dass die Handlung „über den gewöhnlichen Unternehmensbetrieb“ hinausgeht, und dazu, dass die Zustimmung fehlt oder Einspruch erhoben wurde.
* **Gewöhnliches Geschäft gegen den Einspruch** (§ 171 Abs 3): Der Absatz nennt auch Handlungen „gegen Einspruch“, verlangt aber das Wissen um ein Überschreiten, das es hier nicht gibt. Kannte der Dritte den Einspruch, bleibt es `offen`; kannte er ihn nicht, ist er geschützt.
* **Rücktritt und Kündigung ohne Genehmigung** (§ 171 Abs 3): Gehört die Vertragsauflösung zum gewöhnlichen Betrieb, passt die erste Bedingung ebenso wenig; dann `offen`.
* **Fehlende Unterschrift** (§ 169 Abs 3): Ein Vermögensverzeichnis ohne eigenhändige Unterschrift oder ohne die Bereitschaft, es vor Gericht zu unterfertigen, ist nicht die vorgeschriebene Urkunde; der Antrag geht zur Verbesserung zurück. Dasselbe gilt für fehlende Jahresabschlüsse und für einen Plan mit weniger als 30 % (`IO.Sanierung.entscheidung`).
* **Darlehen, Belastungsverbot:** nach OLG Wien 3 R 179/25b und RS0010812 (zur AO) nicht gewöhnlich. Was sonst gewöhnlich ist, bleibt eine Eingabe.

## Spannungen

### Zeit, um fehlende Unterlagen erst zu erstellen
**Art:** Materialien

**Wortlaut:** § 169 Abs 5 (`NOR40118003`): „Fehlt im Antrag das gesetzlich vorgeschriebene Vorbringen oder sind ihm nicht alle vorgeschriebenen Urkunden angeschlossen, so ist der Schriftsatz zur Verbesserung zurückzustellen.“ Zur Länge der Frist steht nichts.

**Materialien:** ErläutRV 612 BlgNR XXIV. GP 30: Die Frist ‚darf aber vom Insolvenzgericht nicht so lange bemessen werden, dass dem Schuldner noch Zeit gegeben wird, die erforderlichen Unterlagen überhaupt erst zu erstellen‘.

**Rechtsprechung:** OLG Wien 6 R 142/24g, RW0001095 (2024), nebenbei: »Ohne konkurrierenden Gläubigerantrag kann« auch »eine Verbesserungsfrist für Urkunden gesetzt werden, die erst erstellt werden müssen«. Die Entscheidung nennt zwei frühere des OLG Wien (ZIK 2014/225, 2015/31), die den Materialien folgen.

**Modell:** legt sich nicht fest. `ueberAntrag` nimmt nur, ob die Frist abgelaufen ist; wie lang sie sein darf, bleibt offen, auch ohne Antrag eines Gläubigers.

## Zeitlicher Bereich

* §§ 169 bis 171 und 173 bis 175 gelten für Verfahren, die nach dem 30. Juni 2010 eröffnet oder wieder aufgenommen wurden (§ 273 Abs 1, `NOR40118062`; `IO.Sanierungsverfahren.geltendesRecht`). Davor gab es dafür das Ausgleichsverfahren. Die Funktionen kennen diesen Stichtag nicht.

## Nicht modelliert

* Belege zu den Angaben (§ 169 Abs 4), Verhalten, aus dem Nachteile zu erwarten sind, im Einzelnen (§ 170 Abs 1 Z 1), Eigenverwaltung von Privatpersonen (§§ 186 ff).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 169, 170, 171, 173, 174, 175 IO (Sanierungsverfahren mit Eigenverwaltung: Antrag, Entziehung, Geschäfte des Schuldners), OGH 6 Ob 208/13a, 3 Ob 243/11y, OLG Wien 6 R 142/24g, 3 R 179/25b | `io_eigenverwaltung_antrag`, `io_eigenverwaltung_abschluesse`, `io_eigenverwaltung_unterschrift`, `io_eigenverwaltung_90_tage`, `io_eigenverwaltung_entziehung`, `io_eigenverwaltung_entzogen_ab`, `io_eigenverwaltung_handlung`, `io_eigenverwaltung_schliessung`, `io_eigenverwaltung_unwirksam`, `io_eigenverwaltung_prozess`, `io_eigenverwaltung_masseforderung`, `io_eigenverwaltung_unterhalt`

namespace AustrianLawLean.IO.Eigenverwaltung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (argKalender Ende)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.IO.Sanierung (Eigenverwaltungsantrag Entscheidung entscheidung antragVollstaendig)
open AustrianLawLean.IO.Sanierungsverfahren (Schuldnerart anwendbar)
open AustrianLawLean.IO.Unternehmensfortfuehrung (schliessenOderOeffnen)
open AustrianLawLean.IO.WirkungEroeffnung (wirkungsbeginn)
open AustrianLawLean.ZPO.Bevollmaechtigte34 (tagesfristEnde)
open AustrianLawLean.ZPO.FristenFestsetzung (befugnis)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn)

/-! ## Antrag (§ 169) -/

/-- § 169 Abs 2: Hat der Schuldner genug Jahresabschlüsse vorgelegt? `pflicht`: Er muss nach Unternehmensrecht Jahresabschlüsse aufstellen. `jahre`: abgeschlossene Geschäftsjahre seit Beginn des Unternehmens. `vorgelegt`: für wie viele der letzten Jahre er sie vorlegt.
    * @key p169/abs2/satz1
    * @key p169/abs2/satz2 -/
def abschluesseGenuegen (pflicht : Bool) (jahre vorgelegt : Nat) : Bool := !pflicht || decide (min jahre 3 ≤ vorgelegt)

/-- Drei Jahre genügen, bei jungen Unternehmen alle. -/
theorem io_eigenverwaltung_abschluesse : abschluesseGenuegen true 10 3 = true ∧ abschluesseGenuegen true 10 2 = false ∧ abschluesseGenuegen true 2 2 = true ∧ abschluesseGenuegen true 2 1 = false ∧ abschluesseGenuegen false 10 0 = true := by
  decide

/-- Was das Vermögensverzeichnis und die Jahresabschlüsse erfüllen müssen (§ 169 Abs 2 und 3). -/
structure Beilagen where
  /-- Abs 3: Der Schuldner hat das Vermögensverzeichnis eigenhändig unterschrieben. -/
  unterschrieben : Bool
  /-- Abs 3: Er hat sich zugleich bereit erklärt, dessen Richtigkeit vor Gericht zu unterfertigen. -/
  bereit : Bool
  /-- Abs 2: Er muss nach Unternehmensrecht Jahresabschlüsse aufstellen. -/
  abschlusspflicht : Bool
  /-- Abs 2: abgeschlossene Geschäftsjahre seit Beginn des Unternehmens. -/
  jahre : Nat
  /-- Abs 2: für wie viele der letzten Jahre er die Abschlüsse vorlegt. -/
  vorgelegt : Nat
  deriving DecidableEq, Repr

/-- Eine Firma mit zehn Geschäftsjahren, die alles beilegt. -/
def beilagenVollstaendig : Beilagen := ⟨true, true, true, 10, 3⟩

/-- § 169: Was geschieht mit dem Antrag auf Eigenverwaltung? `vorEroeffnung`: Er wurde vor der Eröffnung gestellt; später gibt es keine Eigenverwaltung mehr (OLG Wien 6 R 56/25m). `fristVorbei`: Die Frist zur Verbesserung ist abgelaufen. Quote, Urkunden und Angaben prüft `IO.Sanierung.entscheidung`; das Vermögensverzeichnis zählt nur mit Unterschrift und Bereitschaft, und ob die Jahresabschlüsse genügen, ergibt sich allein aus `b`.
    * @key p169/abs1
    * @key p169/abs3
    * @nicht-modelliert p169/abs4: Belege, soweit zumutbar.
    * @key p169/abs5/satz1
    * @key p169/abs5/satz2 -/
def ueberAntrag (s : Schuldnerart) (vorEroeffnung : Bool) (a : Eigenverwaltungsantrag) (b : Beilagen) (fristVorbei : Bool) : Entscheidung :=
  if anwendbar s = .besteht && vorEroeffnung then
    entscheidung { a with
      vermoegensverzeichnis := a.vermoegensverzeichnis && b.unterschrieben && b.bereit
      jahresabschluesse := abschluesseGenuegen b.abschlusspflicht b.jahre b.vorgelegt } fristVorbei
  else .keineEigenverwaltung

/-- Mit 30 % und allen Unterlagen ja, mit 29,9 % zuerst zurück zur Verbesserung, nach der Eröffnung nicht mehr. -/
theorem io_eigenverwaltung_antrag :
    let e := fun s vorher a => ueberAntrag s vorher a beilagenVollstaendig
    e .juristischePerson true antragVollstaendig false = .eigenverwaltung ∧ e .juristischePerson false antragVollstaendig false = .keineEigenverwaltung ∧ e .juristischePerson true { antragVollstaendig with quotePromille := 299 } false = .verbesserungAuftragen ∧ e .juristischePerson true { antragVollstaendig with status := false } true = .keineEigenverwaltung ∧ e (.mensch false) true antragVollstaendig false = .keineEigenverwaltung ∧ e (.mensch true) true antragVollstaendig false = .eigenverwaltung := by
  decide

/-- Fehlt die Unterschrift, die Bereitschaft oder ein Jahresabschluss, geht der Antrag zurück; nach Ablauf der Frist gibt es keine Eigenverwaltung. -/
theorem io_eigenverwaltung_unterschrift :
    let e := fun b => ueberAntrag .juristischePerson true antragVollstaendig b
    e { beilagenVollstaendig with unterschrieben := false } false = .verbesserungAuftragen ∧ e { beilagenVollstaendig with bereit := false } false = .verbesserungAuftragen ∧ e { beilagenVollstaendig with vorgelegt := 2 } false = .verbesserungAuftragen ∧ e { beilagenVollstaendig with unterschrieben := false } true = .keineEigenverwaltung ∧ e { beilagenVollstaendig with abschlusspflicht := false, vorgelegt := 0 } false = .eigenverwaltung ∧ ueberAntrag .juristischePerson true { antragVollstaendig with vermoegensverzeichnis := false } beilagenVollstaendig false = .verbesserungAuftragen := by
  decide

/-! ## Entziehung (§ 170) -/

/-- Frühestes und spätestes Ende einer Frist von `n` Tagen ab der Bekanntmachung. -/
def nTage (bekanntmachung : Datum) (n : Nat) : Ende := Ende.aus (bekanntmachung.plusTage n).toTag (tagesfristEnde (argKalender .offen) (wirkungsbeginn bekanntmachung).toTag n)

/-- § 170 Abs 1 Z 3: Frühestes und spätestes Ende der Annahmefrist: 90 Tage, vom 5. April 2020 bis zum 29. Juni 2021 120 Tage („Die Frist des § 170 Abs. 1 Z 3 IO beträgt 120 Tage.“, § 7 Abs 4 2. COVID-19-JuBG). Lesart:
    Die 120 Tage gelten auch für eine am 5. April noch laufende Frist; reicht die längere Frist über den 29. Juni 2021 hinaus, ist zwischen beiden offen (§ 7 tritt „mit 30. Juni 2021 außer Kraft“, § 17 Abs 8, `NOR40235191`, also nicht „mit Ablauf“; ob er am 30. Juni noch gilt, ist offen).
    * @key 20011115/p7/abs4 -/
def annahmefrist170 (bekanntmachung : Datum) : Ende :=
  let alt := nTage bekanntmachung 90
  let neu := nTage bekanntmachung 120
  if alt.spaet < AustrianLawLean.AVG.Fristen.tagNr 2020 4 5 || AustrianLawLean.AVG.Fristen.tagNr 2021 6 30 < bekanntmachung.toTag then alt
  else if neu.spaet ≤ AustrianLawLean.AVG.Fristen.tagNr 2021 6 29 then neu
  else Ende.aus (min alt.frueh neu.frueh) (max alt.spaet neu.spaet)

/-- § 170 Abs 1 Z 3: Ist die Eigenverwaltung am Tag `heute` zu entziehen, weil der Plan nicht rechtzeitig angenommen wurde? `angenommen`: Tag der Annahme durch die Gläubiger.
    * @key p170/abs1/z3 -/
def zuSpaetAngenommen (bekanntmachung heute : Datum) (angenommen : Option Datum) : Wertung :=
  match angenommen with
  | some tag => if Datum.le tag heute then ((annahmefrist170 bekanntmachung).rechtzeitig tag.toTag).nicht else ((annahmefrist170 bekanntmachung).rechtzeitig heute.toTag).nicht
  | none => ((annahmefrist170 bekanntmachung).rechtzeitig heute.toTag).nicht

/-- Bekanntmachung am 1. März 2027: Der 30. Mai ist ein Sonntag, der 31. ein Montag. Bis 30. Mai ist alles in Ordnung, am 31. ist es offen, am 1. Juni zu spät. Bekanntmachung am 26. Februar: Der 90. Tag nach dem Folgetag ist Freitag, der 28. Mai. Bekanntmachung am 13. Juli: Die Tage enden am 11. oder 12. Oktober. Endet die spätere Zählung an einem Sonntag (24. Oktober) oder am Nationalfeiertag, ist auch der nächste Werktag noch offen. -/
theorem io_eigenverwaltung_90_tage :
    let z := zuSpaetAngenommen ⟨2027, 3, 1⟩
    z ⟨2027, 5, 30⟩ none = .nein ∧ z ⟨2027, 5, 31⟩ none = .offen ∧ z ⟨2027, 6, 1⟩ none = .ja ∧ z ⟨2027, 7, 1⟩ (some ⟨2027, 5, 30⟩) = .nein ∧ z ⟨2027, 7, 1⟩ (some ⟨2027, 6, 1⟩) = .ja ∧ z ⟨2027, 5, 1⟩ (some ⟨2027, 6, 1⟩) = .nein ∧
    zuSpaetAngenommen ⟨2027, 2, 26⟩ ⟨2027, 5, 27⟩ none = .nein ∧ zuSpaetAngenommen ⟨2027, 2, 26⟩ ⟨2027, 5, 28⟩ none = .offen ∧ zuSpaetAngenommen ⟨2027, 2, 26⟩ ⟨2027, 5, 29⟩ none = .ja ∧ zuSpaetAngenommen ⟨2027, 7, 13⟩ ⟨2027, 10, 12⟩ none = .offen ∧ zuSpaetAngenommen ⟨2027, 7, 13⟩ ⟨2027, 10, 13⟩ none = .ja ∧
    zuSpaetAngenommen ⟨2027, 7, 26⟩ ⟨2027, 10, 27⟩ none = .ja ∧ zuSpaetAngenommen ⟨2027, 7, 25⟩ ⟨2027, 10, 25⟩ none = .offen ∧ zuSpaetAngenommen ⟨2027, 7, 27⟩ ⟨2027, 10, 27⟩ none = .offen := by
  decide +kernel

/-- § 170 Abs 1: Muss das Gericht die Eigenverwaltung entziehen und einen Masseverwalter bestellen? Eines genügt. `nachteile`: Es sind Umstände bekannt, die Nachteile für die Gläubiger erwarten lassen. `konkurs`: Das Verfahren ist auf Konkursverfahren umzubenennen (`IO.Sanierungsverfahren.umbenennen`). `zuSpaet`: 90 Tage ohne Annahme (`zuSpaetAngenommen`). `schuldnerWill`: Der Schuldner beantragt es.
    * @key p170/abs1/satz1
    * @key p170/abs1/z1
    * @key p170/abs1/z2
    * @key p170/abs1/z4 -/
def entziehen (nachteile konkurs zuSpaet : Wertung) (schuldnerWill : Bool) : Ausgang := folgeWenn (nachteile.oder (konkurs.oder (zuSpaet.oder (Wertung.ofBool schuldnerWill))))

/-- Jeder der vier Gründe reicht. -/
theorem io_eigenverwaltung_entziehung : entziehen .ja .nein .nein false = .besteht ∧ entziehen .nein .ja .nein false = .besteht ∧ entziehen .nein .nein .ja false = .besteht ∧ entziehen .nein .nein .nein true = .besteht ∧ entziehen .nein .nein .nein false = .nichtGeregelt ∧ entziehen .offen .nein .nein false = .offen := by
  decide

/-- § 170 Abs 2: Erster Tag, an dem die Entziehung wirkt.
    * @key p170/abs2 -/
def entzogenAb (bekanntmachung : Datum) : Datum := bekanntmachung.folgetag

/-- Bekannt gemacht am 31. Mai, wirksam am 1. Juni um 0 Uhr, auch an einem Sonntag. -/
theorem io_eigenverwaltung_entzogen_ab : entzogenAb ⟨2027, 5, 31⟩ = ⟨2027, 6, 1⟩ ∧ entzogenAb ⟨2027, 6, 5⟩ = ⟨2027, 6, 6⟩ := by
  decide +kernel

/-! ## Was der Schuldner darf (§ 171) -/

/-- Was der Schuldner tut. -/
inductive Handlung where
  /-- Ein Geschäft im gewöhnlichen Unternehmensbetrieb, auch der Eintritt in einen offenen Vertrag, wenn er dazu gehört (6 Ob 208/13a). -/
  | gewoehnlich
  /-- Ein Geschäft darüber hinaus, etwa ein Darlehen (OLG Wien 3 R 179/25b). -/
  | darueberHinaus
  /-- Rücktritt, Kündigung oder Auflösung eines Vertrags nach §§ 21, 23 oder 25. `gewoehnlich`: Das gehört hier zum gewöhnlichen Betrieb. -/
  | vertragLoesen (gewoehnlich : Wertung)
  deriving DecidableEq, Repr

/-- § 171 Abs 1: Darf der Schuldner das tun? `genehmigt`: Der Sanierungsverwalter hat es genehmigt. `einspruchVorher`: Sein Einspruch ist dem Schuldner vor der Handlung zugekommen.
    * @key p171/abs1/satz1
    * @key p171/abs1/satz2
    * @key p171/abs1/satz3 -/
def darf (genehmigt einspruchVorher : Bool) : Handlung → Ausgang
  | .gewoehnlich => befugnis (Wertung.ofBool !einspruchVorher)
  | .darueberHinaus | .vertragLoesen _ => befugnis (Wertung.ofBool genehmigt)

/-- Ware bestellen geht ohne Nachfrage, außer der Verwalter hat vorher Nein gesagt. Ein Darlehen oder eine Kündigung braucht sein Ja. -/
theorem io_eigenverwaltung_handlung : darf false false .gewoehnlich = .besteht ∧ darf false true .gewoehnlich = .ausgeschlossen ∧ darf false false .darueberHinaus = .ausgeschlossen ∧ darf true false .darueberHinaus = .besteht ∧ darf false false (.vertragLoesen .ja) = .ausgeschlossen ∧ darf true false (.vertragLoesen .ja) = .besteht := by
  decide

/-- § 171 Abs 2: Schließen oder wieder öffnen darf der Schuldner sein Unternehmen nur mit Bewilligung des Gerichts, der Sanierungsverwalter genügt nicht. Es rechnet dieselbe Funktion wie beim Masseverwalter (`IO.Unternehmensfortfuehrung.schliessenOderOeffnen`); § 115 gilt entsprechend.
    * @key p171/abs2 -/
theorem io_eigenverwaltung_schliessung : schliessenOderOeffnen true = .besteht ∧ schliessenOderOeffnen false = .ausgeschlossen := by
  decide

/-- Was der Dritte zur Zeit des Geschäfts wusste oder wissen musste (RS0051572 zur AO). -/
structure Drittkenntnis where
  /-- Es geht über den gewöhnlichen Unternehmensbetrieb hinaus. -/
  ueberGewoehnlich : Wertung
  /-- Der Sanierungsverwalter hat nicht zugestimmt. -/
  ohneZustimmung : Wertung
  /-- Er hat Einspruch erhoben. -/
  einspruch : Wertung
  deriving DecidableEq, Repr

/-- § 171 Abs 3: Ist die Handlung gegenüber den Insolvenzgläubigern unwirksam? `aufgehoben`: Das Insolvenzverfahren ist rechtskräftig aufgehoben; dann wird sie wirksam (OLG Wien 3 R 179/25b). Schuldner und Vertragspartner können sich nie darauf berufen.
    * @key p171/abs3 -/
def unwirksam (genehmigt einspruchVorher : Bool) (h : Handlung) (k : Drittkenntnis) (aufgehoben : Bool) : Wertung :=
  if aufgehoben || darf genehmigt einspruchVorher h = .besteht then .nein
  else match h with
  | .gewoehnlich => k.einspruch.und .offen
  | .darueberHinaus => k.ueberGewoehnlich.und (k.ohneZustimmung.oder k.einspruch)
  | .vertragLoesen gewoehnlich => (k.ohneZustimmung.oder k.einspruch).und (if gewoehnlich = .nein then k.ueberGewoehnlich else .offen)

/-- Der Kreditgeber weiß, dass der Verwalter nicht zugestimmt oder widersprochen hat: unwirksam. Musste er beides nicht wissen, ist er geschützt. -/
theorem io_eigenverwaltung_unwirksam :
    let u := fun h k => unwirksam false true h k false
    u .darueberHinaus ⟨.ja, .ja, .nein⟩ = .ja ∧ u .darueberHinaus ⟨.ja, .nein, .nein⟩ = .nein ∧ u .darueberHinaus ⟨.nein, .ja, .nein⟩ = .nein ∧ u .darueberHinaus ⟨.ja, .nein, .ja⟩ = .ja ∧ u .darueberHinaus ⟨.nein, .nein, .ja⟩ = .nein ∧ u (.vertragLoesen .nein) ⟨.ja, .nein, .ja⟩ = .ja ∧ u .gewoehnlich ⟨.nein, .ja, .ja⟩ = .offen ∧ u .gewoehnlich ⟨.ja, .ja, .nein⟩ = .nein ∧ u (.vertragLoesen .nein) ⟨.ja, .ja, .nein⟩ = .ja ∧ u (.vertragLoesen .nein) ⟨.nein, .ja, .nein⟩ = .nein ∧ u (.vertragLoesen .ja) ⟨.nein, .ja, .nein⟩ = .offen ∧ u (.vertragLoesen .ja) ⟨.nein, .nein, .nein⟩ = .nein ∧
    unwirksam false true .darueberHinaus ⟨.ja, .ja, .nein⟩ true = .nein ∧ unwirksam true false .darueberHinaus ⟨.ja, .ja, .nein⟩ false = .nein ∧ unwirksam false false .gewoehnlich ⟨.ja, .ja, .ja⟩ false = .nein := by
  decide

/-! ## Prozesse, Schulden, Unterhalt (§§ 173 bis 175) -/

/-- Wer im Verfahren für die Masse auftritt. -/
inductive Vertreter where
  /-- Der Schuldner. -/
  | schuldner
  /-- Der Sanierungs- oder Masseverwalter. -/
  | verwalter
  deriving DecidableEq, Repr

/-- § 173 mit 3 Ob 243/11y: Wer führt das Verfahren, und wem ist zuzustellen? `eigenverwaltung`: Sie besteht noch. `inIhremUmfang`: Die Sache gehört zur Eigenverwaltung und nicht zu den Vorbehalten des § 172.
    * @key p173/t1 -/
def fuehrtProzess (eigenverwaltung inIhremUmfang : Bool) : Vertreter := if eigenverwaltung && inIhremUmfang then .schuldner else .verwalter

/-- Eine offene Kundenrechnung klagt der Schuldner selbst ein, eine Anfechtungsklage der Verwalter. -/
theorem io_eigenverwaltung_prozess : fuehrtProzess true true = .schuldner ∧ fuehrtProzess true false = .verwalter ∧ fuehrtProzess false true = .verwalter := by
  decide

/-- § 174 mit § 171: Ist die Forderung aus einem Geschäft des Schuldners nach der Eröffnung eine Masseforderung, die vor den alten Schulden bezahlt wird? Ist sie es hiernach nicht, bleibt § 46 zu prüfen.
    * @key p174/t1 -/
def masseforderung (genehmigt einspruchVorher : Bool) (h : Handlung) : Ausgang := folgeWenn (Wertung.ofBool (darf genehmigt einspruchVorher h = .besteht))

/-- Wer normal liefert, wird voll bezahlt; wer ohne Genehmigung Kredit gibt, kann sich nicht auf § 174 berufen. -/
theorem io_eigenverwaltung_masseforderung : masseforderung false false .gewoehnlich = .besteht ∧ masseforderung false false .darueberHinaus = .nichtGeregelt ∧ masseforderung true false .darueberHinaus = .besteht ∧ masseforderung false true .gewoehnlich = .nichtGeregelt := by
  decide

/-- § 175: Was der Schuldner höchstens für sich und seine Familie verbrauchen darf, in Cent. `unerlaesslich`: was eine bescheidene Lebensführung kostet.
    * @key p175/t1 -/
def fuerSichCent (vorhanden unerlaesslich : Nat) : Nat := min vorhanden unerlaesslich

/-- Nicht mehr als nötig und nicht mehr als da ist. -/
theorem io_eigenverwaltung_unterhalt : fuerSichCent 1000000 180000 = 180000 ∧ fuerSichCent 100000 180000 = 100000 := by
  decide

/-- Frühjahr 2020: Bekanntmachung am 1. Februar: 120 statt 90 Tage (§ 7 Abs 4 2. COVID-19-JuBG), Ende zwischen dem 31. Mai (Pfingstsonntag) und dem 2. Juni. Bekanntmachung am 1. Dezember 2019: Die 90 Tage enden vor dem 5. April, es bleibt bei 90. -/
example :
    zuSpaetAngenommen ⟨2020, 2, 1⟩ ⟨2020, 5, 31⟩ none = .nein ∧ zuSpaetAngenommen ⟨2020, 2, 1⟩ ⟨2020, 6, 2⟩ none = .offen ∧
    zuSpaetAngenommen ⟨2020, 2, 1⟩ ⟨2020, 6, 3⟩ none = .ja ∧ zuSpaetAngenommen ⟨2019, 12, 1⟩ ⟨2020, 3, 4⟩ none = .ja ∧ zuSpaetAngenommen ⟨2021, 1, 4⟩ ⟨2021, 5, 4⟩ none = .nein ∧ zuSpaetAngenommen ⟨2021, 1, 4⟩ ⟨2021, 5, 8⟩ none = .ja ∧
    zuSpaetAngenommen ⟨2021, 7, 1⟩ ⟨2021, 10, 4⟩ none = .ja := by decide +kernel

/-- Ränder der 120 Tage: Die 90 Tage enden vor dem 5. April (3. Jänner 2020) oder nicht (4. Jänner); die 120 Tage reichen bis zum 29. Juni 2021 (28. Februar 2021) oder darüber hinaus (1. März 2021: `offen`). -/
example :
    zuSpaetAngenommen ⟨2020, 1, 3⟩ ⟨2020, 4, 4⟩ none = .ja ∧
    zuSpaetAngenommen ⟨2020, 1, 4⟩ ⟨2020, 4, 7⟩ none = .nein ∧
    zuSpaetAngenommen ⟨2021, 2, 28⟩ ⟨2021, 6, 1⟩ none = .nein ∧
    zuSpaetAngenommen ⟨2021, 2, 28⟩ ⟨2021, 7, 1⟩ none = .ja ∧
    zuSpaetAngenommen ⟨2021, 3, 1⟩ ⟨2021, 6, 15⟩ none = .offen := by decide +kernel

/-- Bekanntmachung am 30. Juni 2021, ob § 7 an diesem Tag noch gilt, ist offen: Zwischen den 90 und den 120 Tagen `offen`. -/
example :
    zuSpaetAngenommen ⟨2021, 6, 30⟩ ⟨2021, 10, 4⟩ none = .offen := by decide +kernel

end AustrianLawLean.IO.Eigenverwaltung
