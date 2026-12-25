import AustrianLawLean.Grundlagen.MaterielleFrist
import AustrianLawLean.ElWG.Versorgung

/-!
# Telekom: Rechnung, Einspruch, Zahlungsverzug und Sperren (§§ 138, 142, 143, 145 TKG 2021)

Fassung: RIS, geltende Fassung am 5. Dezember 2026, CC BY 4.0. Telekommunikationsgesetz 2021 (TKG 2021,
Gesetzesnummer 20011678): § 138 (`NOR40238596`), § 142 (`NOR40238600`), § 143 (`NOR40238601`),
§ 145 (`NOR40238603`). Für diese Bestimmungen ist im RIS (Abfrage mit `--datum 2027-12-01`) keine
andere, künftige Fassung kundgemacht.

Zitate:
* **§ 138 Abs 3 Satz 1 TKG 2021:** „Wird die Rechnung oder der Einzelentgeltnachweis in elektronischer
  Form zur Verfügung gestellt, muss es dem Endnutzer möglich sein, beides auf gesondertes Verlangen
  entgeltfrei in Papierform übermittelt zu erhalten.“
* **§ 138 Abs 3 Satz 2 TKG 2021:** „Sofern es sich um ein Endnutzerverhältnis handelt, dessen
  Vertragsinhalt nicht die Zusendung von Rechnungen oder Einzelentgeltnachweisen in elektronischer Form
  ermöglicht, hat die Übermittlung der Rechnung oder des Einzelentgeltnachweises in Papierform zu
  erfolgen.“
* **§ 138 Abs 4 Satz 1 TKG 2021:** „Wird die Rechnung in elektronischer Form zur Verfügung gestellt, ist
  sie in einem speicherfähigen Format, wie z. B. im pdf-Format, an eine vom Endnutzer bekannt gegebene
  elektronische Adresse zu übermitteln und vom Anbieter für einen Zeitraum von sieben Jahren
  unentgeltlich zur Verfügung zu halten.“
* **§ 138 Abs 1 TKG 2021:** „Die Entgelte für einen Internetzugangsdienst oder nummerngebundenen
  interpersonellen Kommunikationsdienst sind in Form eines Einzelentgeltnachweises darzustellen, in
  welchem sämtliche Verbindungen, für die ein Entgelt verrechnet wurde, in chronologischer Reihenfolge
  aufgelistet sind.“
* **§ 142 Abs 1 Satz 2 TKG 2021:** „Von der Sperre von nummerngebundenen Diensten von Drittanbietern sind
  alle für Dienste von Drittanbietern gewidmeten Nummernbereiche umfasst, soweit diese mit mehr als EUR
  0,20 pro Minute oder Event verrechnet werden können.“
* **§ 142 Abs 2 TKG 2021:** „Anbieter haben, unbeschadet abweichender gesetzlicher oder vertraglicher
  Bestimmungen, das Recht, den Anschluss eines Endnutzers für Dienste von Drittanbietern dauerhaft und
  kostenfrei zu sperren, wenn der Endnutzer Entgelte für solche Dienste in zumindest zwei
  aufeinanderfolgenden Rechnungsperioden bestreitet.“
* **§ 143 TKG 2021:** „Anbieter von Telekommunikationsdiensten dürfen im Falle des Zahlungsverzugs eines
  Endnutzers eine Diensteunterbrechung oder -abschaltung nur dann vornehmen, wenn sie den Endnutzer
  zuvor unter Androhung der Diensteunterbrechung oder -abschaltung und unter Setzung einer Nachfrist
  von mindestens zwei Wochen erfolglos gemahnt haben. Für die gänzliche Sperre des betroffenen Dienstes,
  bei dem Zahlungsverzug besteht, darf der Anbieter ein angemessenes Bearbeitungsentgelt vereinbaren.
  Unterbricht der Anbieter lediglich einzelne Teile des betroffenen Dienstes, darf hiefür kein
  gesondertes Entgelt vereinbart werden. Eine Unterbrechung des Zugangs zu Notrufen ist nicht zulässig.
  Eine Abschaltung oder Unterbrechung von Leistungen des Universaldienstes im Sinne des § 106 Abs. 1
  darf nicht erfolgen, wenn der Endnutzer ausschließlich mit Verpflichtungen aus einem anderen
  Vertragsverhältnis des Universaldienstes oder aus einem sonstigen Vertragsverhältnis mit dem Anbieter
  säumig ist.“
* **§ 145 Abs 1 TKG 2021:** „Bezweifelt ein Endnutzer die Richtigkeit der ihm verrechneten Entgelte für
  einen Kommunikationsdienst, so hat der Anbieter auf schriftlichen Antrag alle der Ermittlung dieses
  Betrages zugrunde gelegten Faktoren zu überprüfen und anhand des Ergebnisses dieser Überprüfung die
  Richtigkeit der Verrechnung schriftlich zu bestätigen oder die Verrechnung entsprechend zu ändern.
  Derartige Anträge können innerhalb von drei Monaten ab Rechnungslegung eingebracht werden.“
* **§ 145 Abs 2 TKG 2021:** „Wird der Regulierungsbehörde ein Einspruch gegen die von einem Anbieter
  verrechneten Entgelte für einen Kommunikationsdienst schriftlich zur Kenntnis gebracht, so wird ab
  diesem Zeitpunkt die Fälligkeit des in Rechnung gestellten und bestrittenen Betrages bis zur
  Schlichtung aufgeschoben. Der Aufschub der Fälligkeit endet, wenn nicht binnen drei Monaten ab Erhalt
  der Antwort des Anbieters auf den Einspruch gemäß Abs. 1 ein Antrag nach § 205 Abs. 1 gestellt wird.
  Unabhängig davon kann der Anbieter den Betrag, der dem Durchschnitt der letzten drei
  Abrechnungsperioden entspricht, sofort fällig stellen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Zu den Kernbestimmungen §§ 143 und 145 TKG 2021 liefert das RIS keine Rechtsprechung: Abfragen
`ris.py judikatur "TKG 2021 §143"` und `"TKG 2021 §145"` beim OGH (Justiz), jeweils 0 Treffer. Zur
Vorgängerbestimmung § 70 TKG 2003 gibt es OGH RS0123618 (`ECLI:AT:OGH0002:2008:RS0123618`): »§ 70 TKG
gewährt dem Dienstebetreiber kein Recht, eine Sperre vorzunehmen, sondern beschränkt nur dessen
Möglichkeiten der Vertragsgestaltung. Voraussetzung für die Zulässigkeit einer Sperre ist daher, dass
diese im Vertrag - etwa nach maßgebenden AGB - vereinbart wurde.« Das Modell überträgt das als
**Analogie** auf § 143 TKG 2021 (der Wortlaut ist ähnlich, entschieden ist es dazu nicht): die Sperre
braucht eine Vertragsgrundlage (Parameter `vertragsgrundlage` in `sperreZulaessig`), und § 143
`mahnmaengel` zählt nur die Mängel nach dem Gesetzeswortlaut.

## Befunde

* **Eine Mahnung genügt als Mahnverfahren (`tkg_eine_mahnung_elwg_zwei`):** Nach § 143 TKG verlangt das
  Gesetz als Voraussetzung nur eine erfolglose Mahnung mit Androhung und zwei Wochen Nachfrist (die Sperre
  braucht darüber hinaus eine Vertragsgrundlage); die Stromabschaltung nach § 34 ElWG verlangt zumindest zwei
  Mahnungen, eine eingeschrieben. Die Nachfrist ist beidseitig mindestens 14 Tage.
* **Notruf nie, Universaldienst nur wegen eigener Schuld (`notruf_nie_gesperrt`,
  `universaldienst_nur_bei_eigenem_verzug`):** Der Zugang zu Notrufen darf nie unterbrochen werden;
  Leistungen des Universaldienstes darf der Anbieter nicht abschalten, wenn der Endnutzer nur mit
  einem anderen Vertragsverhältnis säumig ist.
* **Bearbeitungsentgelt nur bei gänzlicher Sperre (`bearbeitungsentgelt_nur_gaenzlich`):** Bei
  teilweiser Unterbrechung darf kein gesondertes Entgelt vereinbart werden.
* **Einspruch schiebt die Fälligkeit nur teilweise auf (`faellig_nie_ueber_bestritten`,
  `aufschub_grenztage`):** Der Anbieter kann trotz Einspruch höchstens den Durchschnitt der
  letzten drei Abrechnungsperioden sofort fällig stellen, nie mehr als den bestrittenen Betrag. Der
  Aufschub endet, wenn nicht binnen drei Monaten ab Antwort ein Schlichtungsantrag nach § 205 Abs 1
  gestellt wird.
* **Sperre für Drittanbieter nach zwei bestrittenen Rechnungen (`drittanbietersperre_zwei_perioden`).**

**Annahmen:** (1) Die Mahnfrist wird in ganzen Tagen gezählt, die Fristen für Antrag und Aufschub (je drei Monate)
aus Daten; ob sie an einem freien Tag rücken, sagt das Gesetz nicht (`offen` bis zum spätesten Ende). (2) Der bestrittene Betrag ist die ganze Rechnung; unbestrittene Teile sind fällig und werden
nicht modelliert. (3) Der Durchschnitt der letzten drei Abrechnungsperioden ist ein Parameter in Cent.

## Nicht modelliert

* Inhalt des Einzelentgeltnachweises (§ 138 Abs 2, 5 bis 7), Löschfristen, Hinweise auf der Rechnung.
* Die Schlichtung (§ 205), die Erstattung während des Schlichtungsverfahrens (§ 145 Abs 3), Verzugszinsen
  und Hemmung der Verjährung (Abs 4), die Pauschalabgeltung bei nicht ermittelbarem Entgelt (Abs 5).
* Die Höhe des Bearbeitungsentgelts (angemessen), Sicherheitssperren (§ 142 Abs 1), die jährliche
  entgeltfreie Sperre im Einzelnen, die Kostenbeschränkung (§ 130) und der Universaldienst (§ 106).
* Wann Zahlungsverzug vorliegt und die Rechtsfolgen einer unzulässigen Sperre (Schadenersatz).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 138, 142, 143, 145 TKG 2021 (Rechnung, Einspruch, Zahlungsverzug, Sperre); Vergleich mit § 34 ElWG, OGH RS0123618 (Vorgänger, Analogie) | `tkg_eine_mahnung_elwg_zwei`, `notruf_nie_gesperrt`, `faellig_nie_ueber_bestritten`, `aufschub_grenztage`

namespace AustrianLawLean.TKG.Entgelt

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender argKalender)
open AustrianLawLean.Grundlagen.MaterielleFrist (inFristVerschiebungOffen)

/-! ## Zahlungsverzug und Sperre (§ 143) -/

/-- Die Mahnung des Anbieters vor einer Unterbrechung oder Abschaltung. -/
structure Mahnung where
  /-- § 143 Satz 1: Die Mahnung droht die Diensteunterbrechung oder -abschaltung an. -/
  mitAndrohung : Bool
  /-- § 143 Satz 1: Die gesetzte Nachfrist in Tagen (mindestens zwei Wochen). -/
  nachfristTage : Nat
  /-- § 143 Satz 1: Die Mahnung blieb erfolglos (die Nachfrist ist ohne Zahlung abgelaufen). -/
  erfolglos : Bool
  deriving DecidableEq, Repr

/-- Mängel der Mahnung nach dem Wortlaut des § 143 Satz 1. -/
inductive Mangel where
  /-- Keine Androhung der Unterbrechung oder Abschaltung. -/
  | ohneAndrohung
  /-- Nachfrist unter zwei Wochen (14 Tage). -/
  | nachfristZuKurz
  /-- Die Mahnung war nicht erfolglos (Nachfrist läuft noch oder es wurde gezahlt). -/
  | nichtErfolglos
  deriving DecidableEq, Repr

/-- § 143 Satz 1: Die Mängel der Mahnung. -/
def mahnmaengel (m : Mahnung) : List Mangel :=
  (if !m.mitAndrohung then [Mangel.ohneAndrohung] else []) ++
  (if m.nachfristTage < 14 then [Mangel.nachfristZuKurz] else []) ++
  (if !m.erfolglos then [Mangel.nichtErfolglos] else [])

/-- § 143 Satz 1: Eine Unterbrechung oder Abschaltung wegen Zahlungsverzugs setzt eine erfolglose
    Mahnung mit Androhung und mindestens zwei Wochen Nachfrist voraus (keine Mängel). Das heißt
    nicht, dass die Sperre sonst zulässig ist (Notruf, Universaldienst, Vertragsgrundlage). -/
def mahnungGenuegt (m : Mahnung) : Bool := (mahnmaengel m).isEmpty

/-- Umfang der Unterbrechung. -/
inductive Umfang where
  /-- Gänzliche Sperre des betroffenen Dienstes (§ 143 Satz 2). -/
  | gaenzlich
  /-- Unterbrechung einzelner Teile des Dienstes (§ 143 Satz 3). -/
  | teilweise
  /-- Unterbrechung des Zugangs zu Notrufen (§ 143 Satz 4). -/
  | notruf
  deriving DecidableEq, Repr

/-- § 143 Satz 4: Eine Unterbrechung des Zugangs zu Notrufen ist nicht zulässig. -/
def umfangZulaessig : Umfang → Bool
  | .notruf => false
  | _ => true

/-- § 143 Satz 2 und 3: Ein Bearbeitungsentgelt darf nur für die gänzliche Sperre vereinbart werden. -/
def bearbeitungsentgeltVereinbarbar : Umfang → Bool
  | .gaenzlich => true
  | _ => false

/-- § 143 Satz 5: Eine Abschaltung von Leistungen des Universaldienstes ist nicht zulässig, wenn der
    Endnutzer ausschließlich mit Verpflichtungen aus einem anderen Vertragsverhältnis säumig ist.
    `verzugImUniversaldienstVertrag`: Der Zahlungsverzug besteht im Vertragsverhältnis über die
    Universaldienstleistung selbst. -/
def universaldienstAbschaltbar (verzugImUniversaldienstVertrag : Bool) : Bool :=
  verzugImUniversaldienstVertrag

/-- Eine Sperre wegen Zahlungsverzugs ist nach § 143 und der Analogie zu OGH RS0123618 (Vorgänger
    § 70 TKG 2003) zulässig, wenn die Mahnung genügt, der Umfang zulässig ist und die Sperre im Vertrag
    vorgesehen ist (`vertragsgrundlage`, Parameter). Für den Universaldienst kommt die Bedingung nach
    Satz 5 hinzu (`universaldienstOk`, Parameter: `true` für andere Dienste). -/
def sperreZulaessig (m : Mahnung) (u : Umfang) (vertragsgrundlage universaldienstOk : Bool) : Bool :=
  mahnungGenuegt m && umfangZulaessig u && vertragsgrundlage && universaldienstOk

/-- § 142 Abs 2: Das Recht auf dauerhafte, kostenfreie Sperre von Diensten von Drittanbietern besteht,
    wenn der Endnutzer Entgelte dafür in zumindest zwei aufeinanderfolgenden Rechnungsperioden
    bestreitet (`aufeinanderfolgendBestritten` zählt die Perioden in Folge, in denen Entgelte für
    Dienste von Drittanbietern bestritten wurden). -/
def drittanbietersperreRecht (aufeinanderfolgendBestritten : Nat) : Bool :=
  decide (2 ≤ aufeinanderfolgendBestritten)

/-- § 142 Abs 1 Satz 2: Von der Sperre sind Nummernbereiche für Dienste von Drittanbietern umfasst, soweit
    sie mit mehr als 0,20 Euro (20 Cent) pro Minute oder Event verrechnet werden können. -/
def inSperreUmfasst (hoechstpreisCentProMinuteOderEvent : Nat) : Bool :=
  decide (20 < hoechstpreisCentProMinuteOderEvent)

/-! ## Überprüfung der Entgelte (§ 145) -/

/-- § 145 Abs 1 Satz 2: Der Antrag auf Überprüfung kann „innerhalb von drei Monaten ab Rechnungslegung eingebracht werden“: bis zum Tag, der der
    Rechnungslegung drei Monate später entspricht. Ob ein Ende an einem freien Tag rückt, sagt das Gesetz nicht (`offen` bis zum spätesten Ende). -/
def antragRechtzeitig (k : Fristkalender) (rechnungslegung antrag : Datum) : Wertung :=
  inFristVerschiebungOffen k (rechnungslegung.plusMonate 3) antrag

/-- § 145 Abs 2 Satz 2: Besteht der Aufschub der Fälligkeit noch? Er endet, „wenn nicht binnen drei Monaten ab Erhalt der Antwort des Anbieters auf
    den Einspruch … ein Antrag nach § 205 Abs. 1 gestellt wird“. `antwort`: Tag des Erhalts der Antwort, `antragAm`: Tag des Schlichtungsantrags
    (`none`: nicht gestellt), `heute`: Tag der Prüfung. Wurde der Antrag rechtzeitig gestellt, gilt der Aufschub bis zur Schlichtung (deren Ende ist
    nicht modelliert). Ein Ende an einem freien Tag ist `offen`. -/
def aufschubBesteht (k : Fristkalender) (antwort heute : Datum) (antragAm : Option Datum) : Wertung :=
  Wertung.oder
    (match antragAm with
     | some a => inFristVerschiebungOffen k (antwort.plusMonate 3) a
     | none => .nein)
    (inFristVerschiebungOffen k (antwort.plusMonate 3) heute)

/-- § 145 Abs 2: Der Betrag, den der Anbieter trotz Einspruch bei der Regulierungsbehörde sofort fällig
    stellen kann. Besteht der Aufschub (`aufschub`), höchstens der Durchschnitt der letzten drei
    Abrechnungsperioden, nie mehr als der bestrittene Betrag; sonst der ganze bestrittene Betrag.
    Beträge in Cent. -/
def sofortFaelligCent (aufschub : Bool) (bestrittenCent durchschnittCent : Nat) : Nat :=
  if aufschub then min bestrittenCent durchschnittCent else bestrittenCent

/-! ## Rechnung (§ 138) -/

/-- Anspruch auf Papier nach § 138 Abs 3. -/
inductive Papier where
  /-- Elektronische Rechnung, Papier auf gesondertes Verlangen entgeltfrei (Satz 1). -/
  | entgeltfreiAufVerlangen
  /-- Der Vertrag ermöglicht keine elektronische Zusendung: Papier ist zu übermitteln (Satz 2); zum
      Entgelt sagt § 138 nichts. -/
  | pflicht
  /-- Elektronische Rechnung, Papier nicht verlangt: § 138 Abs 3 greift nicht. -/
  | keinAnspruch
  deriving DecidableEq, Repr

/-- § 138 Abs 3. -/
def papier (vertragErlaubtElektronisch verlangt : Bool) : Papier :=
  if !vertragErlaubtElektronisch then .pflicht
  else if verlangt then .entgeltfreiAufVerlangen else .keinAnspruch

/-- § 138 Abs 4 Satz 1: Elektronische Rechnungen sind sieben Jahre unentgeltlich zur Verfügung zu
    halten. -/
def abrufbarkeitOk (jahre : Nat) : Bool := decide (7 ≤ jahre)

/-- § 138 Abs 1: Die Verbindungen sind in chronologischer Reihenfolge aufzulisten (Zeitpunkte
    aufsteigend, gleiche Zeitpunkte erlaubt). -/
def chronologisch : List Nat → Bool
  | a :: b :: rest => decide (a ≤ b) && chronologisch (b :: rest)
  | _ => true

/-! ## Sätze -/

/-- § 143 Satz 4: Der Zugang zu Notrufen wird nie gesperrt, welche Mahnung auch vorliegt. -/
theorem notruf_nie_gesperrt (m : Mahnung) (v u : Bool) :
    sperreZulaessig m .notruf v u = false := by
  simp [sperreZulaessig, umfangZulaessig]

/-- § 143 Satz 5: Wer nur in einem anderen Vertragsverhältnis säumig ist, dessen Universaldienst wird
    nicht abgeschaltet, auch bei genügender Mahnung und Vertragsgrundlage. -/
theorem universaldienst_nur_bei_eigenem_verzug (m : Mahnung) (u : Umfang) (v : Bool) :
    sperreZulaessig m u v (universaldienstAbschaltbar false) = false := by
  simp [sperreZulaessig, universaldienstAbschaltbar]

/-- Ohne genügende Mahnung ist keine Sperre zulässig (§ 143 Satz 1). -/
theorem keine_sperre_ohne_mahnung (m : Mahnung) (h : mahnungGenuegt m = false) (u : Umfang)
    (v w : Bool) : sperreZulaessig m u v w = false := by
  simp [sperreZulaessig, h]

/-- Eine genügende Mahnung hat Androhung, mindestens 14 Tage Nachfrist und blieb erfolglos
    (§ 143 Satz 1, Äquivalenz mit dem Wortlaut). -/
theorem mahnung_genuegt_gdw (m : Mahnung) :
    mahnungGenuegt m = true ↔ (m.mitAndrohung = true ∧ 14 ≤ m.nachfristTage ∧ m.erfolglos = true) := by
  obtain ⟨a, n, e⟩ := m
  cases a <;> cases e <;> simp [mahnungGenuegt, mahnmaengel] <;> omega

/-- Ein Bearbeitungsentgelt kann nur für die gänzliche Sperre vereinbart werden (§ 143 Satz 2, 3). -/
theorem bearbeitungsentgelt_nur_gaenzlich (u : Umfang) :
    bearbeitungsentgeltVereinbarbar u = true ↔ u = .gaenzlich := by
  cases u <;> simp [bearbeitungsentgeltVereinbarbar]

/-- Vergleich mit § 34 ElWG: Eine Mahnung mit Androhung und 14 Tagen Nachfrist genügt nach § 143 TKG,
    dem Stromanbieter fehlt damit noch eine zweite Mahnung (und die weiteren Förmlichkeiten). Die
    Nachfrist ist in beiden Fällen mindestens zwei Wochen. -/
theorem tkg_eine_mahnung_elwg_zwei :
    mahnungGenuegt { mitAndrohung := true, nachfristTage := 14, erfolglos := true } = true ∧
    ElWG.Versorgung.Hindernis.zuWenigeMahnungen ∈
      ElWG.Versorgung.mahnmaengel
        { mahnungen := 1, kuerzesteNachfristTage := 14, zweiteMahnungMitFolgen := true,
          letzteEingeschrieben := true, hinweiseBeiJederMahnung := true,
          tageSeitLetzterMahnung := 14 } ∧
    ElWG.Versorgung.Hindernis.nachfristZuKurz ∉
      ElWG.Versorgung.mahnmaengel
        { mahnungen := 1, kuerzesteNachfristTage := 14, zweiteMahnungMitFolgen := true,
          letzteEingeschrieben := true, hinweiseBeiJederMahnung := true,
          tageSeitLetzterMahnung := 14 } := by
  decide

/-- Der sofort fällig gestellte Betrag übersteigt nie den bestrittenen (§ 145 Abs 2). -/
theorem faellig_nie_ueber_bestritten (a : Bool) (b d : Nat) : sofortFaelligCent a b d ≤ b := by
  unfold sofortFaelligCent
  split
  · exact Nat.min_le_left _ _
  · exact Nat.le_refl _

/-- Der Aufschub nützt dem Endnutzer: mit Aufschub wird nie mehr fällig als ohne. -/
theorem aufschub_nie_mehr_faellig (b d : Nat) :
    sofortFaelligCent true b d ≤ sofortFaelligCent false b d := by
  simp only [sofortFaelligCent, ite_true]
  exact Nat.min_le_left _ _

/-- Grenztage (§ 145 Abs 2 Satz 2), Antwort am 10. März 2027: Ohne Antrag besteht der Aufschub am 10. Juni, am 12. Juni (Samstag) ist es offen, ab dem
    15. Juni ist er beendet; ein Antrag am 10. Juni erhält ihn auch ein Jahr später, ein Antrag am 15. Juni nicht. -/
theorem aufschub_grenztage :
    aufschubBesteht argKalender ⟨2027, 3, 10⟩ ⟨2027, 6, 10⟩ none = .ja ∧
    aufschubBesteht argKalender ⟨2027, 3, 12⟩ ⟨2027, 6, 14⟩ none = .offen ∧
    aufschubBesteht argKalender ⟨2027, 3, 10⟩ ⟨2027, 6, 15⟩ none = .nein ∧
    aufschubBesteht argKalender ⟨2027, 3, 10⟩ ⟨2028, 6, 10⟩ (some ⟨2027, 6, 10⟩) = .ja ∧
    aufschubBesteht argKalender ⟨2027, 3, 10⟩ ⟨2028, 6, 10⟩ (some ⟨2027, 6, 15⟩) = .nein := by
  decide +kernel

/-- Grenztage (§ 145 Abs 1 Satz 2), Rechnung am 10. März 2027: Antrag am 10. Juni rechtzeitig, am 11. Juni verspätet. -/
theorem antrag_grenztage :
    antragRechtzeitig argKalender ⟨2027, 3, 10⟩ ⟨2027, 6, 10⟩ = .ja ∧
    antragRechtzeitig argKalender ⟨2027, 3, 10⟩ ⟨2027, 6, 11⟩ = .nein := by
  decide +kernel

/-- Zwei bestrittene aufeinanderfolgende Rechnungsperioden genügen für die Drittanbietersperre, eine
    nicht (§ 142 Abs 2). -/
theorem drittanbietersperre_zwei_perioden (n : Nat) :
    drittanbietersperreRecht n = true ↔ 2 ≤ n := by
  simp [drittanbietersperreRecht]

/-! ## Nicht-Leerheit: Beispiele -/

/-- Eine vollständige Mahnung: Androhung, drei Wochen, erfolglos. -/
def mahnungOk : Mahnung := { mitAndrohung := true, nachfristTage := 21, erfolglos := true }

example : mahnungGenuegt mahnungOk = true := by decide
example : mahnmaengel { mahnungOk with mitAndrohung := false } = [.ohneAndrohung] := by decide
example : mahnmaengel { mahnungOk with nachfristTage := 7 } = [.nachfristZuKurz] := by decide
example : mahnmaengel { mahnungOk with erfolglos := false } = [.nichtErfolglos] := by decide
example : mahnmaengel { mitAndrohung := false, nachfristTage := 0, erfolglos := false } =
    [.ohneAndrohung, .nachfristZuKurz, .nichtErfolglos] := by decide
example : mahnungGenuegt { mahnungOk with nachfristTage := 13 } = false := by decide

example : umfangZulaessig .gaenzlich = true := by decide
example : umfangZulaessig .teilweise = true := by decide
example : umfangZulaessig .notruf = false := by decide
example : bearbeitungsentgeltVereinbarbar .gaenzlich = true := by decide
example : bearbeitungsentgeltVereinbarbar .teilweise = false := by decide

example : sperreZulaessig mahnungOk .gaenzlich true true = true := by decide
example : sperreZulaessig mahnungOk .gaenzlich false true = false := by decide
example : sperreZulaessig mahnungOk .teilweise true (universaldienstAbschaltbar true) = true := by decide
example : sperreZulaessig mahnungOk .teilweise true (universaldienstAbschaltbar false) = false := by decide

example : drittanbietersperreRecht 2 = true := by decide
example : drittanbietersperreRecht 1 = false := by decide
example : inSperreUmfasst 21 = true := by decide
example : inSperreUmfasst 20 = false := by decide



/-- Rechnung 120 Euro bestritten, Durchschnitt 80 Euro: mit Aufschub 80 Euro fällig, ohne 120 Euro. -/
example : sofortFaelligCent true 12000 8000 = 8000 := by decide
example : sofortFaelligCent false 12000 8000 = 12000 := by decide
/-- Ist der Durchschnitt höher als der bestrittene Betrag, ist nur dieser fällig. -/
example : sofortFaelligCent true 5000 8000 = 5000 := by decide

example : papier true true = .entgeltfreiAufVerlangen := by decide
example : papier true false = .keinAnspruch := by decide
example : papier false false = .pflicht := by decide
example : abrufbarkeitOk 7 = true := by decide
example : abrufbarkeitOk 6 = false := by decide
example : chronologisch [1, 2, 2, 5] = true := by decide
example : chronologisch [3, 2] = false := by decide

end AustrianLawLean.TKG.Entgelt
