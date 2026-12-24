import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.UGB.Schiffer
import AustrianLawLean.UGB.SchifferEntlassungHeuer
import AustrianLawLean.UGB.FrachtvertragSeetuechtigkeitLadeplatz
import AustrianLawLean.UGB.UmladungVerdeckLadezeit
import AustrianLawLean.UGB.LiegegeldLadezeitBerechnung

/-!
# Seehandel: Löschplatz, Anzeige, Löschzeit und Überliegezeit (§§ 592 bis 597 UGB)

Fassung: RIS, geltende Fassung vom 18. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 592 (`NOR12022126`), § 593 (`NOR12022127`), § 594 (`NOR12022128`), § 595 (`NOR12022129`), § 596 (`NOR12022130`), § 597 (`NOR12022131`).

Fünftes Buch ‚Seehandel‘, Vierter Abschnitt ‚Frachtgeschäft zur Beförderung von Gütern‘, im Anschluss an Fautfracht, Teilladung und Stückgüter (§§ 586 bis 591, Modul zu Fautfracht, Teilladung und Stückgütern); Inkrafttreten laut RIS: 1. 3. 1939. Die Vorschriften über die Löschung spiegeln die über die Einladung (§§ 560 bis 576, Module zu Ladeplatz, Ladezeit und Liegegeld). **Vorrang:** Die Hamburger Regeln (BGBl. Nr. 836/1993, für Österreich in Kraft seit 1. 8. 1994) gehen in ihrem Anwendungsbereich (Art. 2) vor. **Geltung (RIS, 18. 12. 2026):** Der RIS-Text der §§ 592 bis 597 trägt keinen Aufhebungs- und keinen Derogationsvermerk; die Konsolidierung nennt keine spätere Änderung. Zur Geltung des Fünften Buches insgesamt gilt, was im Kopf des Moduls zu den Allgemeinen Vorschriften des Seehandels (Paket 10, §§ 474 bis 480) belegt ist: formell geltendes Recht, selten angewendet, so in OGH 7Ob116/17k, 7Ob212/10t und 6Ob295/98w (nach der RIS-Anmerkung zu § 662 gibt es keine österreichischen Häfen), kein authentischer Text, Vermerke ‚aufgehoben‘ nur bei § 474 und ‚derogiert‘ bei § 521 und § 566 Abs 2. Das Modell rechnet nach dem RIS-Text. Modelliert ist: der Löschplatz nach Anweisung der Empfänger oder ortsüblich (§ 592), die Kostentragung der Löschung (§ 593), die Anzeige der Löschbereitschaft, der Beginn der Löschzeit, die Überliegezeit und das Liegegeld (§ 594), die Quelle der Löschzeit und die Dauer der Überliegezeit (§ 595), der Beginn der Überliegezeit samt Erklärung des Verfrachters und deren Form (§ 596) sowie die Zählung der Tage von Lösch- und Überliegezeit (§ 597). Wo der Text schweigt, ist das Ergebnis `offen` oder `none`, nie ‚nein‘; ‚nein‘ steht nur, wo der Text es bestimmt oder eine notwendige Bedingung feststehend fehlt.

Zitate:
* **§ 592 UGB:**
  * § 592 Abs 1: „Der Schiffer hat zur Löschung der Ladung das Schiff an den Platz hinzulegen, der ihm von demjenigen, an welchen die Ladung abzuliefern ist (Empfänger), oder, wenn die Ladung an mehrere Empfänger abzuliefern ist, von sämtlichen Empfängern angewiesen wird.“
  * § 592 Abs 2: „Erfolgt die Anweisung nicht rechtzeitig oder wird nicht von sämtlichen Empfängern derselbe Platz angewiesen oder gestatten die Wassertiefe, die Sicherheit des Schiffes oder die örtlichen Verordnungen oder Einrichtungen die Befolgung der Anweisung nicht, so hat der Schiffer an dem ortsüblichen Löschungsplatz anzulegen.“
* **§ 593 UGB:**
  * § 593: „Sofern nicht durch Vertrag oder durch die örtlichen Verordnungen des Löschungshafens und in deren Ermangelung durch einen daselbst bestehenden Ortsgebrauch ein anderes bestimmt ist, werden die Kosten der Ausladung aus dem Schiffe von dem Verfrachter, alle übrigen Kosten der Löschung von dem Ladungsempfänger getragen.“
* **§ 594 UGB:**
  * § 594 Abs 1: „Bei der Verfrachtung eines Schiffes im ganzen hat der Schiffer, sobald er zum Löschen fertig und bereit ist, dies dem Empfänger anzuzeigen.“
  * § 594 Abs 2: „Ist der Empfänger dem Schiffer unbekannt, so ist die Anzeige durch öffentliche Bekanntmachung in ortsüblicher Weise zu bewirken.“
  * § 594 Abs 3: „Mit dem auf die Anzeige folgenden Tage beginnt die Löschzeit.“
  * § 594 Abs 4: „Über die Löschzeit hinaus hat der Verfrachter nur dann auf die Abnahme der Ladung noch länger zu warten, wenn es vereinbart ist (Überliegezeit).“
  * § 594 Abs 5 Satz 1: „Für die Löschzeit kann, sofern nicht das Gegenteil bedungen ist, keine besondere Vergütung verlangt werden.“
  * § 594 Abs 5 Satz 2: „Dagegen ist dem Verfrachter für die Überliegezeit eine Vergütung (Liegegeld) zu gewähren.“
  * § 594 Abs 6: „In Ansehung der Höhe des Liegegeldes finden die Vorschriften des § 572 Anwendung.“
* **§ 595 UGB:**
  * § 595 Abs 1 Satz 1: „Ist die Dauer der Löschzeit durch Vertrag nicht festgesetzt, so wird sie durch die örtlichen Verordnungen des Löschungshafens und in deren Ermangelung durch den daselbst bestehenden Ortsgebrauch bestimmt.“
  * § 595 Abs 1 Satz 2: „Besteht auch ein solcher Ortsgebrauch nicht, so gilt als Löschzeit eine den Umständen des Falles angemessene Frist.“
  * § 595 Abs 2: „Ist eine Überliegezeit, nicht aber deren Dauer, durch Vertrag bestimmt, so beträgt die Überliegezeit vierzehn Tage.“
  * § 595 Abs 3: „Enthält der Vertrag nur die Festsetzung eines Liegegeldes, so ist anzunehmen, daß eine Überliegezeit ohne Bestimmung der Dauer vereinbart sei.“
* **§ 596 UGB:**
  * § 596 Abs 1: „Ist die Dauer der Löschzeit oder der Tag, mit welchem die Löschzeit enden soll, durch Vertrag bestimmt, so beginnt die Überliegezeit ohne weiteres mit dem Ablaufe der Löschzeit.“
  * § 596 Abs 2 Satz 1: „In Ermangelung einer solchen vertragsmäßigen Bestimmung beginnt die Überliegezeit erst, nachdem der Verfrachter dem Empfänger erklärt hat, daß die Löschzeit abgelaufen sei.“
  * § 596 Abs 2 Satz 2: „Der Verfrachter kann schon innerhalb der Löschzeit dem Empfänger erklären, an welchem Tage er die Löschzeit für abgelaufen halte.“
  * § 596 Abs 2 Satz 3: „In diesem Falle ist zum Ablaufe der Löschzeit und zum Beginne der Überliegezeit eine neue Erklärung des Verfrachters nicht erforderlich.“
  * § 596 Abs 3: „Auf die im Abs. 2 erwähnten Erklärungen des Verfrachters finden die Vorschriften des § 571 Anwendung.“
* **§ 597 UGB:**
  * § 597 Abs 1: „Bei der Berechnung der Lösch- und Überliegezeit werden die Tage in ununterbrochen fortlaufender Reihenfolge gezählt; insbesondere kommen in Ansatz die Sonntage und die Feiertage sowie diejenigen Tage, an welchen der Empfänger durch Zufall die Ladung abzunehmen verhindert ist.“
  * § 597 Abs 2 Satz 1: „Nicht in Ansatz kommen jedoch die Tage, an denen durch Wind und Wetter oder durch irgendeinen anderen Zufall entweder“
  * § 597 Abs 2 Z 1: „die Beförderung nicht nur der im Schiffe befindlichen, sondern jeder Art von Ladung von dem Schiffe an das Land oder“
  * § 597 Abs 2 Z 2: „die Ausladung aus dem Schiffe“
  * § 597 Abs 2 Schlussteil: „verhindert ist.“


Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 18. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 592, § 593, § 594, § 595, § 596 und § 597 (je 0 Treffer). Nicht abgefragt: VwGH und VfGH. Zu diesen Paragraphen keine Rechtssätze gefunden (0 Treffer heißt nur: unter „UGB §592“ bis „UGB §597“ ist im RIS nichts verzeichnet; ob es Rechtsprechung gibt, die die Bestimmungen anders zitiert, ist nicht geprüft).

## Spannungen

Keine Spannung zwischen Wortlaut und Rechtsprechung belegt (keine Rechtssätze).

**Wortlautfragen ohne Rechtssatz** (nicht als Spannung geführt):
* § 592 Abs 2 nennt drei Gründe, an denen eine Anweisung nach Abs 1 scheitert (nicht rechtzeitig, nicht von sämtlichen Empfängern derselbe Platz, Befolgung nicht gestattet); jeder allein genügt (‚oder‘). ‚Rechtzeitig‘ und ‚gestatten‘ sind Wertungen; hat ein Empfänger noch nicht angewiesen, steht ‚derselbe Platz‘ nicht fest (`offen`). Das Modell folgt dem Muster des Ladeplatzes (§ 560) und führt den Platz als Text (`Loeschplatz`).
* § 593 trennt die ‚Kosten der Ausladung aus dem Schiffe‘ (Verfrachter) von ‚allen übrigen Kosten der Löschung‘ (Ladungsempfänger). Wo die Grenze liegt, sagt der Text nicht; das Modell nimmt die Art der Kosten als Eingabe. Ist durch Vertrag, Verordnung oder Ortsgebrauch etwas anderes bestimmt, nennt § 593 keinen Träger (Ausgang ‚anders bestimmt‘); der Ortsgebrauch zählt nur, wenn keine Verordnung die Frage regelt.
* § 594 Abs 1 verlangt die Anzeige ‚bei der Verfrachtung eines Schiffes im ganzen‘; für Teil, Raum und Stückgüter sagt § 594 Abs 1 nichts (`offen`). Nach § 603 gelten die §§ 594 bis 602 auch bei Verfrachtung eines Teils oder Raumes (Modul zu Liegegeld und Hinterlegung), nach § 605 für die Rechte des ursprünglichen Verfrachters bei Unterfrachtverträgen; das Modell führt diese Verweise im anderen Modul.
* § 594 Abs 3: ‚Mit dem auf die Anzeige folgenden Tage beginnt die Löschzeit‘. Ob dieser Beginntag als erster Tag der Löschzeit mitzählt, sagt der Text nicht; das Modell folgt der Lesart des Moduls zur Ladezeit (§ 567 Abs 2): Der Beginntag zählt als erster Tag (Ende = Beginntag + Dauer − 1).
* § 594 Abs 4 sagt, der Verfrachter habe über die Löschzeit hinaus ‚nur dann‘ länger zu warten, ‚wenn es vereinbart ist‘: Das ist eine notwendige Bedingung. Fehlt die Vereinbarung feststehend, besteht die Pflicht nicht (`nein`); ist sie getroffen, folgt die Pflicht aus der Vereinbarung selbst, nicht aus Abs 4 (`offen`).
* § 594 Abs 5 Satz 2 und Abs 6: Das Liegegeld bestimmt der Vertrag, sonst gilt billiges Ermessen nach § 572 (Modul zu Liegegeld und Ladezeit); das Modell gibt die Höhe nur, wenn der Vertrag sie bestimmt (`none` sonst, nie null).
* § 595 Abs 1 Satz 2 nennt eine ‚den Umständen des Falles angemessene Frist‘ ohne Zahl: Die Dauer ist dann nicht angegeben (`none`). § 595 Abs 2 sagt, die Überliegezeit betrage vierzehn Tage, wenn die Dauer nicht bestimmt ist; Abs 3 vermutet bei bloßem Liegegeld eine Überliegezeit ohne Bestimmung der Dauer. Ist das Gegenteil dargetan, sagt der Text nichts zur Dauer (`none`).
* § 596 Abs 2: Am Tag der Erklärung des Verfrachters ist offen, ob die Überliegezeit schon begonnen hat (wie § 569 Abs 2, Modul zu Umladung, Verdeck und Ladezeit); davor ist sie nicht begonnen, danach hängt der Beginn davon ab, ob die Löschzeit abgelaufen ist. Satz 3 (keine neue Erklärung nötig, wenn der Tag schon innerhalb der Löschzeit erklärt wurde) ist im maßgeblichen Tag aufgehoben (Satz 1: Tag der Erklärung; Satz 2: erklärter Tag).
* § 597 Abs 1 sagt, Sonntage, Feiertage und Tage, an denen der Empfänger ‚durch Zufall die Ladung abzunehmen verhindert ist‘, kämen ‚in Ansatz‘; Abs 2 nimmt Tage der Verhinderung der Beförderung jeder Art von Ladung an das Land und der Ausladung aus. **Lesart des Modells** (wie § 573): Die Verhinderung nur der Abnahme dieser Ladung lässt den Tag in Ansatz kommen, die Verhinderung der Beförderung jeder Art von Ladung oder der Ausladung nicht. Ein ausgenommener Tag schiebt das Ende der Lösch- und der Überliegezeit um einen Tag hinaus (die Zeit, die verstreicht, ohne in Ansatz zu kommen, wird nicht mitgezählt); das Modell führt die ausgenommenen Tage als Eingabe (`AusgenommeneTage`: Mindestzahl der feststehend ausgenommenen und Höchstzahl der möglicherweise ausgenommenen Tage, aus den Tagen der Zeit berechnet von `ausgenommeneTageLoeschen`) und rechnet das Ende erst danach. Die Tage der Liste sind alle Tage von Beginn der Zeit bis zum Prüftag, auch die durch die Verlängerung hinzugekommenen. **Fristfunktion des Endes (offen):** Ob das Ende der Löschzeit und der Überliegezeit, wenn es auf einen freien Tag fällt, auf den nächsten Werktag rückt, sagt der Wortlaut nicht (Art 5 EuFrÜb, Karfreitag offen; § 597 Abs 1 ordnet die ununterbrochene Zählung der Tage an, nicht ausdrücklich das Unterbleiben der Verschiebung). Das Modell rechnet zwei benannte Lesarten und gibt dazwischen `offen` (`endeLesarten`): Lesart (a) reiner Zeitablauf (die Fristfunktion `zeitablauf` der Grundlagen: Ende ist das rechnerische), Lesart (b) Handlungsfrist nach der Voreinstellung des Zivilrechts (`Fristfunktion.zivilrecht`: Ende rückt auf den nächsten Werktag). Gibt es keine ausgenommenen Tage, entspricht das dem bisherigen Verhalten; ein ausgenommener Tag, der nicht feststeht, lässt das späteste Ende wandern, ohne dass das früheste sich ändert.

## Befunde

* **Löschplatz und Kosten (`loeschplatz_ortsueblich`, `kosten_593_gdw`):** Der Schiffer legt an den angewiesenen Platz, wenn alle Empfänger denselben Platz rechtzeitig anweisen und die Befolgung gestattet ist; scheitert einer der drei Gründe feststehend, an den ortsüblichen Löschungsplatz. Die Kosten der Ausladung trägt der Verfrachter, alle übrigen Kosten der Löschung der Ladungsempfänger, sofern nichts anderes bestimmt ist.
* **Anzeige und Löschzeit (`anzeige_594_gdw`, `loeschzeitbeginn_tag`, `warten_594_gdw`, `liegegeld_594_gdw`, `loeschzeit_beispiele`):** Bei Verfrachtung eines Schiffes im ganzen ist die Löschbereitschaft anzuzeigen, bei unbekanntem Empfänger durch öffentliche Bekanntmachung; die Löschzeit beginnt am Tag nach der Anzeige; Wartepflicht über die Löschzeit hinaus fehlt ohne Vereinbarung; für die Löschzeit gibt es keine besondere Vergütung, für die Überliegezeit Liegegeld nach § 572.
* **Quelle und Überliegezeit (`quelle_595_vorrang`, `ueberliegezeit_595_gdw`, `ueberliegezeit_beginn_596`):** Die Dauer der Löschzeit bestimmt der Vertrag, sonst die Verordnung, der Ortsgebrauch, zuletzt eine angemessene Frist; die Überliegezeit beträgt ohne bestimmte Dauer vierzehn Tage; sie beginnt bei vertraglicher Bestimmung mit dem Ablauf der Löschzeit, sonst erst nach der Erklärung des Verfrachters; die Erklärung ist formfrei.
* **Zählung der Tage (`in_ansatz_597_gdw`, `tage_in_ansatz_597_spanne`):** Die Tage zählen ununterbrochen; ein Tag kommt nicht in Ansatz, wenn die Beförderung jeder Art von Ladung an das Land oder die Ausladung durch Zufall verhindert ist. Sonntage, Feiertage und die Verhinderung nur der Abnahme wirken im Modell nicht (zwei eigens als `rfl` gekennzeichnete Sätze).

* **Ende der Löschzeit und der Überliegezeit (`ausgenommene_597_spanne`, `ausgenommene_tage_beispiele`):** Das Ende ist Beginn plus Dauer plus die nach § 597 Abs 2 nicht in Ansatz kommenden Tage; ein sicher ausgenommener Tag verschiebt es um einen Tag, ein möglicherweise ausgenommener lässt das späteste Ende wandern; die Fristfunktion des Endes (Zeitablauf oder Handlungsfrist des Zivilrechts) ist offen und führt zwischen den beiden Enden zu `offen`; das Liegegeld hängt am so gerechneten Ende der Überliegezeit.

**Annahmen:**
* Beträge in ganzen Cent; das Liegegeld ist nur dann ein Betrag, wenn der Vertrag es bestimmt, sonst nicht angegeben (`none`, nie null). Tatsachen (Vertragsgegenstand, Löschbereitschaft, Bekanntheit des Empfängers, Quelle der Löschzeit, Sonntag oder Feiertag) sind Pflichteingaben ohne Voreinstellung; ungewisse Tatsachen und unbestimmte Rechtsbegriffe (Rechtzeitigkeit, Gestattung, Abnahmeverhinderung, Verhinderung durch Zufall) sind Wertungen, ebenfalls Pflichteingaben ohne Vorgabewert (der Aufrufer übergibt `.offen`, wo nichts feststeht).
* Dauern sind Tage; Fristenden werden über die Bausteine der Grundlagen gerechnet (Modul zu Umladung, Verdeck und Ladezeit): Das Ende der Löschzeit und der Überliegezeit (Beginn plus Dauer, plus ausgenommene Tage nach § 597 Abs 2) wird über die Fristfunktionen der Grundlagen gerechnet: Lesart (a) Zeitablauf, Lesart (b) Handlungsfrist nach der Voreinstellung des Zivilrechts, dazwischen `offen`; ob ein Ende auf einem freien Tag rückt, bleibt offen. Das Liegegeld nach § 594 Abs 5 Satz 2 hängt am Ende der Überliegezeit (`inUeberliegezeitLoeschen`).
* Alle Aussagen gelten nach dem RIS-Text der geltenden Fassung; zur Geltung des Fünften Buches siehe den Absatz ‚Geltung‘ im Kopf.

## Nicht modelliert

* Die Höhe eines Liegegeldes nach billigem Ermessen (§ 572: der Text nennt nur Kriterien, keine Formel; Modul zu Liegegeld und Ladezeit), der Inhalt örtlicher Verordnungen und Ortsgebräuche, die rechtliche Einordnung, ob Wind und Wetter an einem bestimmten Tag die Beförderung jeder Art von Ladung oder die Ausladung verhinderten (Tatsachen- und Wertungseingabe `Loeschtag`), die Einzelheiten der ‚öffentlichen Bekanntmachung in ortsüblicher Weise‘, der Begriff ‚Empfänger‘ über die Eingabe hinaus und die Form der öffentlichen Urkunde (Beurkundungsrecht außerhalb des Seehandels).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 592 bis 597 UGB (Seehandel, Frachtgeschäft: Löschplatz, Kosten der Löschung, Anzeige und Löschzeit, Überliegezeit und Liegegeld, Erklärung des Verfrachters, Zählung der Tage) | `loeschplatz_ortsueblich`, `kosten_593_gdw`, `anzeige_594_gdw`, `loeschzeitbeginn_tag`, `quelle_595_vorrang`, `ueberliegezeit_beginn_596`, `in_ansatz_597_gdw`

namespace AustrianLawLean.UGB.LoeschplatzLoeschzeitUeberliegezeit

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristfunktion Ende argKalender)
open AustrianLawLean.AVG.Fristen (Tag)
open AustrianLawLean.UGB.Schiffer (nurJa)
open AustrianLawLean.UGB.SchifferEntlassungHeuer (rechtNachAblauf)
open AustrianLawLean.UGB.FrachtvertragSeetuechtigkeitLadeplatz (Vertragsgegenstand Abweichung anderesBestimmt derselbePlatz gemeinsamerPlatz befolgungGestattet)
open AustrianLawLean.UGB.UmladungVerdeckLadezeit (Ueberliegezeit Ladezeitquelle ueberliegezeitBegonnen)
open AustrianLawLean.UGB.LiegegeldLadezeitBerechnung (LiegegeldBestimmung Umstand)

/-! ## § 592: Löschplatz -/

/-- Wohin der Schiffer das Schiff zur Löschung der Ladung zu legen hat. -/
inductive Loeschplatz where
  /-- An den angewiesenen Platz (Abs 1). -/
  | angewiesen (platz : String)
  /-- An den ortsüblichen Löschungsplatz (Abs 2). -/
  | ortsueblicherLoeschungsplatz
  /-- Steht noch nicht fest. -/
  | offen
  deriving DecidableEq, Repr

/-- § 592 Abs 1 und 2: Der Schiffer hat zur Löschung der Ladung das Schiff an den Platz hinzulegen, der ihm vom Empfänger oder von sämtlichen Empfängern angewiesen wird (Abs 1); erfolgt die Anweisung nicht rechtzeitig oder wird nicht von sämtlichen Empfängern derselbe Platz angewiesen oder gestatten Wassertiefe, Sicherheit des Schiffes oder örtliche Vorschriften die Befolgung nicht, so hat er am ortsüblichen Löschungsplatz anzulegen (Abs 2): Jeder der drei Gründe allein führt zum ortsüblichen Platz; stehen alle drei Gründe feststehend nicht vor, ist es der angewiesene gemeinsame Platz; sonst `offen`. Je Empfänger ein Eintrag der Anweisungen: `none` heißt, er hat bisher keinen Platz angewiesen.
    @key p592/abs1, p592/abs2 -/
def loeschplatz (anweisungen : List (Option String)) (rechtzeitig wassertiefe sicherheitDesSchiffes oertlicheVorschriften : Wertung) : Loeschplatz :=
  let grund := Wertung.oder (Wertung.nicht rechtzeitig)
    (Wertung.oder (Wertung.nicht (derselbePlatz anweisungen)) (Wertung.nicht (befolgungGestattet wassertiefe sicherheitDesSchiffes oertlicheVorschriften)))
  match grund with
  | .ja => .ortsueblicherLoeschungsplatz
  | .nein => match gemeinsamerPlatz anweisungen with
    | some p => .angewiesen p
    | none => .offen
  | .offen => .offen

/-- **Befund (§ 592 Abs 2):** Jeder der drei Gründe führt allein zum ortsüblichen Löschungsplatz, gleichgültig, wie die übrigen stehen; stehen alle drei Gründe feststehend nicht vor und weisen alle Empfänger denselben Platz an, ist es dieser Platz. -/
theorem loeschplatz_ortsueblich (a : List (Option String)) (r w s o : Wertung) :
    (r = .nein → loeschplatz a r w s o = .ortsueblicherLoeschungsplatz) ∧
    (derselbePlatz a = .nein → loeschplatz a r w s o = .ortsueblicherLoeschungsplatz) ∧
    (befolgungGestattet w s o = .nein → loeschplatz a r w s o = .ortsueblicherLoeschungsplatz) ∧
    (∀ p, r = .ja → befolgungGestattet w s o = .ja → gemeinsamerPlatz a = some p → derselbePlatz a = .ja →
      loeschplatz a r w s o = .angewiesen p) := by
  refine ⟨fun h => ?_, fun h => ?_, fun h => ?_, fun p hr hb hp hd => ?_⟩
  · simp [loeschplatz, h, Wertung.oder, Wertung.nicht]
  · cases r <;> simp [loeschplatz, h, Wertung.oder, Wertung.nicht]
  · cases r <;> cases hd : derselbePlatz a <;> simp [loeschplatz, h, hd, Wertung.oder, Wertung.nicht]
  · simp [loeschplatz, hr, hb, hp, hd, Wertung.oder, Wertung.nicht]

/-! ## § 593: Kosten der Löschung -/

/-- Die Art der Kosten der Löschung (§ 593). -/
inductive Loeschkostenart where
  /-- Die Kosten der Ausladung aus dem Schiffe. -/
  | ausladungAusDemSchiff
  /-- Alle übrigen Kosten der Löschung. -/
  | uebrigeKostenDerLoeschung
  deriving DecidableEq, Repr

/-- Wer die Kosten der Löschung trägt. -/
inductive Loeschkostentraeger where
  | verfrachter
  | ladungsempfaenger
  /-- Etwas anderes ist bestimmt: § 593 nennt keinen Träger. -/
  | anderesBestimmt
  /-- Steht nicht fest. -/
  | offen
  deriving DecidableEq, Repr

/-- § 593: Sofern nicht durch Vertrag oder durch die örtlichen Verordnungen des Löschungshafens und in deren Ermangelung durch einen dort bestehenden Ortsgebrauch ein anderes bestimmt ist, werden die Kosten der Ausladung aus dem Schiffe von dem Verfrachter, alle übrigen Kosten der Löschung von dem Ladungsempfänger getragen. Die Abweichung bildet dieselbe Struktur wie bei § 561 (dort für den Abladungshafen, hier für den Löschungshafen): Ist feststehend nichts anderes bestimmt, trägt der Verfrachter die Ausladung und der Ladungsempfänger den Rest; ist etwas anderes bestimmt, nennt der Text keinen Träger; sonst `offen`.
    @key p593/t1 -/
def loeschkosten (art : Loeschkostenart) (a : Abweichung) : Loeschkostentraeger :=
  match anderesBestimmt a with
  | .ja => .anderesBestimmt
  | .offen => .offen
  | .nein =>
    match art with
    | .ausladungAusDemSchiff => .verfrachter
    | .uebrigeKostenDerLoeschung => .ladungsempfaenger

/-- **Befund (§ 593):** Ist feststehend nichts anderes bestimmt, trägt der Verfrachter die Ausladung und der Ladungsempfänger alle übrigen Kosten; ein Vertrag, der etwas anderes bestimmt, schlägt Verordnung und Ortsgebrauch; der Ortsgebrauch zählt nur, wenn keine Verordnung die Frage regelt; bei offener Abweichung steht kein Träger fest. -/
theorem kosten_593_gdw (a : Abweichung) :
    (anderesBestimmt a = .nein → loeschkosten .ausladungAusDemSchiff a = .verfrachter ∧
      loeschkosten .uebrigeKostenDerLoeschung a = .ladungsempfaenger) ∧
    (a.vertrag = .ja → loeschkosten .ausladungAusDemSchiff a = .anderesBestimmt ∧
      loeschkosten .uebrigeKostenDerLoeschung a = .anderesBestimmt) ∧
    (anderesBestimmt a = .offen → loeschkosten .ausladungAusDemSchiff a = .offen ∧
      loeschkosten .uebrigeKostenDerLoeschung a = .offen) ∧
    (a.verordnungRegeltFrage = true → anderesBestimmt a = Wertung.oder a.vertrag a.verordnungAnders) ∧
    (a.verordnungRegeltFrage = false → anderesBestimmt a = Wertung.oder a.vertrag a.ortsgebrauchAnders) := by
  refine ⟨fun h => ?_, fun h => ?_, fun h => ?_, fun h => ?_, fun h => ?_⟩
  · simp [loeschkosten, h]
  · simp [loeschkosten, anderesBestimmt, h, Wertung.oder]
  · simp [loeschkosten, h]
  · simp [anderesBestimmt, h]
  · simp [anderesBestimmt, h]

/-! ## § 594: Anzeige, Löschzeit, Überliegezeit und Liegegeld -/

/-- § 594 Abs 1: Bei der Verfrachtung eines Schiffes im ganzen hat der Schiffer, sobald er zum Löschen fertig und bereit ist, dies dem Empfänger anzuzeigen: Die Pflicht besteht bei Verfrachtung des Schiffes im ganzen und Löschbereitschaft (`ja`); sonst sagt Abs 1 nichts (`offen`, nie `nein`).
    @key p594/abs1 -/
def anzeigepflichtLoeschbereit (g : Vertragsgegenstand) (fertigUndBereit : Bool) : Wertung :=
  if g = .schiffImGanzen && fertigUndBereit then .ja else .offen

/-- Der Weg der Anzeige der Löschbereitschaft (§ 594 Abs 1 und 2). -/
inductive Anzeigeweg where
  /-- An den Empfänger (Abs 1). -/
  | anDenEmpfaenger
  /-- Durch öffentliche Bekanntmachung in ortsüblicher Weise (Abs 2). -/
  | oeffentlicheBekanntmachung
  deriving DecidableEq, Repr

/-- § 594 Abs 2: Ist der Empfänger dem Schiffer unbekannt, so ist die Anzeige durch öffentliche Bekanntmachung in ortsüblicher Weise zu bewirken; ist er bekannt, geht die Anzeige an ihn (Abs 1).
    @key p594/abs2 -/
def anzeigeweg (empfaengerBekannt : Bool) : Anzeigeweg :=
  if empfaengerBekannt then .anDenEmpfaenger else .oeffentlicheBekanntmachung

/-- **Befund (§ 594 Abs 1 und 2):** Die Anzeigepflicht besteht genau bei Verfrachtung des Schiffes im ganzen und Löschbereitschaft, sonst `offen`; bei unbekanntem Empfänger ist öffentlich bekanntzumachen, sonst dem Empfänger anzuzeigen. -/
theorem anzeige_594_gdw (g : Vertragsgegenstand) (b e : Bool) :
    (anzeigepflichtLoeschbereit g b = .ja ↔ g = .schiffImGanzen ∧ b = true) ∧ anzeigepflichtLoeschbereit g b ≠ .nein ∧
    (anzeigeweg e = .oeffentlicheBekanntmachung ↔ e = false) ∧ (anzeigeweg e = .anDenEmpfaenger ↔ e = true) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · cases g <;> cases b <;> simp [anzeigepflichtLoeschbereit]
  · cases g <;> cases b <;> simp [anzeigepflichtLoeschbereit]
  · cases e <;> simp [anzeigeweg]
  · cases e <;> simp [anzeigeweg]

/-- § 594 Abs 3: Mit dem auf die Anzeige folgenden Tage beginnt die Löschzeit.
    @key p594/abs3 -/
def loeschzeitBeginn (anzeige : Datum) : Datum := anzeige.folgetag

/-- **Befund (§ 594 Abs 3):** Die Löschzeit beginnt am Tag nach der Anzeige (für gültige Daten ab 2000, auch über Monats- und Jahreswechsel). -/
theorem loeschzeitbeginn_tag (d : Datum) (hd : d.gueltig = true) (h2000 : 2000 ≤ d.jahr) :
    (loeschzeitBeginn d).toTag = d.toTag + 1 :=
  Datum.toTag_folgetag d hd h2000

/-- § 594 Abs 4 und § 595 Abs 3: Ob eine Überliegezeit vereinbart ist: bei Dauer oder ohne Dauer `ja`; beim bloßen Liegegeld nach der Vermutung des § 595 Abs 3 `ja`, solange das Gegenteil nicht dargetan ist (sonst `offen`); sonst `nein`.
    @key p595/abs3 -/
def loeschUeberliegezeitVereinbart (u : Ueberliegezeit) : Wertung :=
  UmladungVerdeckLadezeit.ueberliegezeitVereinbart u

/-- § 594 Abs 4: Über die Löschzeit hinaus hat der Verfrachter nur dann auf die Abnahme der Ladung noch länger zu warten, wenn es vereinbart ist (Überliegezeit): Wie die Überliegezeit vereinbart ist, zeigt `loeschUeberliegezeitVereinbart`. Fehlt die Vereinbarung feststehend, besteht die Pflicht nicht (`nein`: notwendige Bedingung, ‚nur dann‘); sonst `offen` (die Pflicht folgt dann aus der Vereinbarung selbst, nicht aus Abs 4).
    @key p594/abs4 -/
def wartepflichtUeberLoeschzeit (u : Ueberliegezeit) : Wertung :=
  match loeschUeberliegezeitVereinbart u with
  | .nein => .nein
  | _ => .offen

/-- § 594 Abs 5 Satz 1: Für die Löschzeit kann, sofern nicht das Gegenteil bedungen ist, keine besondere Vergütung verlangt werden: Ist das Gegenteil feststehend nicht bedungen, so kann keine verlangt werden (`nein`); sonst `offen`.
    @key p594/abs5/satz1 -/
def verguetungFuerLoeschzeit (gegenteilBedungen : Wertung) : Wertung :=
  match gegenteilBedungen with
  | .nein => .nein
  | _ => .offen

/-- § 594 Abs 5 Satz 2: Dem Verfrachter ist für die Überliegezeit eine Vergütung (Liegegeld) zu gewähren: Der Anspruch besteht, wenn die Überliegezeit vereinbart ist und die Zeit in die Überliegezeit fällt (`ja`); sonst `offen` (die Höhe regeln die §§ 594 Abs 6, 572 UGB, nicht dieses Modul).
    @key p594/abs5/satz2 -/
def liegegeldAnspruchLoeschen (u : Ueberliegezeit) (inUeberliegezeit : Wertung) : Wertung :=
  nurJa (Wertung.und (loeschUeberliegezeitVereinbart u) inUeberliegezeit)

/-- § 594 Abs 6: In Ansehung der Höhe des Liegegeldes finden die Vorschriften des § 572 Anwendung: Der Betrag steht fest (`some`), wenn der Vertrag ihn bestimmt; sonst ist er nicht angegeben (`none`, nie null: billiges Ermessen nach § 572 Abs 1).
    @key p594/abs6 -/
def liegegeldHoehe (b : LiegegeldBestimmung) : Option Nat :=
  match b with
  | .vertrag c => some c
  | .billigesErmessen => none

/-- § 594 Abs 6 (mit § 572 Abs 2): Bei der Bestimmung nach billigem Ermessen ist auf die näheren Umstände, die Heuerbeträge, die Unterhaltskosten der Besatzung und den entgehenden Frachtverdienst Rücksicht zu nehmen (`ja`); bei vertraglicher Bestimmung sagt der Text dazu nichts (`offen`).
    @key p594/abs6 -/
def ruecksichtLoeschen (b : LiegegeldBestimmung) (_u : Umstand) : Wertung :=
  match b with
  | .vertrag _ => .offen
  | .billigesErmessen => .ja

/-- **Befund (§ 594 Abs 4 bis 6):** Eine Pflicht zu warten fehlt feststehend genau ohne Überliegezeit; für die Löschzeit ist keine Vergütung zu verlangen, wenn das Gegenteil feststehend nicht bedungen ist; Liegegeld gebührt bei vereinbarter Überliegezeit und Fall in die Überliegezeit; die Höhe richtet sich nach dem Vertrag, sonst nach billigem Ermessen: wie bei § 572. -/
theorem warten_594_gdw (u : Ueberliegezeit) (w : Wertung) :
    (wartepflichtUeberLoeschzeit u = .nein ↔ u = .nichtVereinbart) ∧ wartepflichtUeberLoeschzeit u ≠ .ja ∧
    (verguetungFuerLoeschzeit w = .nein ↔ w = .nein) ∧ verguetungFuerLoeschzeit w ≠ .ja := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · cases u with
    | nichtVereinbart => simp [wartepflichtUeberLoeschzeit, loeschUeberliegezeitVereinbart, UmladungVerdeckLadezeit.ueberliegezeitVereinbart]
    | mitDauer t => simp [wartepflichtUeberLoeschzeit, loeschUeberliegezeitVereinbart, UmladungVerdeckLadezeit.ueberliegezeitVereinbart]
    | ohneDauer => simp [wartepflichtUeberLoeschzeit, loeschUeberliegezeitVereinbart, UmladungVerdeckLadezeit.ueberliegezeitVereinbart]
    | nurLiegegeld g => cases g <;> simp [wartepflichtUeberLoeschzeit, loeschUeberliegezeitVereinbart, UmladungVerdeckLadezeit.ueberliegezeitVereinbart]
  · cases u with
    | nichtVereinbart => simp [wartepflichtUeberLoeschzeit, loeschUeberliegezeitVereinbart, UmladungVerdeckLadezeit.ueberliegezeitVereinbart]
    | mitDauer t => simp [wartepflichtUeberLoeschzeit, loeschUeberliegezeitVereinbart, UmladungVerdeckLadezeit.ueberliegezeitVereinbart]
    | ohneDauer => simp [wartepflichtUeberLoeschzeit, loeschUeberliegezeitVereinbart, UmladungVerdeckLadezeit.ueberliegezeitVereinbart]
    | nurLiegegeld g => cases g <;> simp [wartepflichtUeberLoeschzeit, loeschUeberliegezeitVereinbart, UmladungVerdeckLadezeit.ueberliegezeitVereinbart]
  · cases w <;> simp [verguetungFuerLoeschzeit]
  · cases w <;> simp [verguetungFuerLoeschzeit]

/-- **Befund (§ 594 Abs 5 Satz 2, Abs 6):** Liegegeld gebührt genau, wenn die Überliegezeit vereinbart ist und die Zeit in der Überliegezeit liegt, sonst `offen`, nie `nein`; die Höhe steht genau bei vertraglicher Bestimmung fest und ist sonst nicht angegeben. -/
theorem liegegeld_594_gdw (u : Ueberliegezeit) (w : Wertung) (b : LiegegeldBestimmung) (x : Umstand) :
    (liegegeldAnspruchLoeschen u w = .ja ↔ loeschUeberliegezeitVereinbart u = .ja ∧ w = .ja) ∧
    liegegeldAnspruchLoeschen u w ≠ .nein ∧
    (∀ c, liegegeldHoehe b = some c ↔ b = .vertrag c) ∧ (liegegeldHoehe b = none ↔ b = .billigesErmessen) ∧
    (ruecksichtLoeschen b x = .ja ↔ b = .billigesErmessen) ∧ ruecksichtLoeschen b x ≠ .nein := by
  refine ⟨?_, ?_, fun c => ?_, ?_, ?_, ?_⟩
  · cases h : loeschUeberliegezeitVereinbart u <;> cases w <;> simp [liegegeldAnspruchLoeschen, nurJa, Wertung.und, h]
  · cases h : loeschUeberliegezeitVereinbart u <;> cases w <;> simp [liegegeldAnspruchLoeschen, nurJa, Wertung.und, h]
  · cases b <;> simp [liegegeldHoehe]
  · cases b <;> simp [liegegeldHoehe]
  · cases b <;> simp [ruecksichtLoeschen]
  · cases b <;> simp [ruecksichtLoeschen]

/-! ## § 595: Dauer der Löschzeit und der Überliegezeit -/

/-- § 595 Abs 1 Satz 1 und 2: Ist die Dauer der Löschzeit durch Vertrag nicht festgesetzt, so wird sie durch die örtlichen Verordnungen des Löschungshafens, in deren Ermangelung durch den dort bestehenden Ortsgebrauch bestimmt; besteht auch ein solcher nicht, so gilt eine den Umständen des Falles angemessene Frist. Die Eingaben sind Tatsachen (Vertrag setzt die Dauer fest, Verordnung besteht, Ortsgebrauch besteht); der Ergebnistyp ist derselbe wie bei der Ladezeit (`Ladezeitquelle`, vier Quellen in der Rangfolge des Textes).
    @key p595/abs1/satz1, p595/abs1/satz2 -/
def loeschzeitquelle (vertragSetztDauerFest verordnungBesteht ortsgebrauchBesteht : Bool) : Ladezeitquelle :=
  if vertragSetztDauerFest then .vertrag
  else if verordnungBesteht then .verordnung
  else if ortsgebrauchBesteht then .ortsgebrauch
  else .angemesseneFrist

/-- **Befund (§ 595 Abs 1):** Der Vertrag geht der Verordnung vor, diese dem Ortsgebrauch und dieser der angemessenen Frist. -/
theorem quelle_595_vorrang (v o g : Bool) :
    (loeschzeitquelle v o g = .vertrag ↔ v = true) ∧
    (loeschzeitquelle v o g = .verordnung ↔ v = false ∧ o = true) ∧
    (loeschzeitquelle v o g = .ortsgebrauch ↔ v = false ∧ o = false ∧ g = true) ∧
    (loeschzeitquelle v o g = .angemesseneFrist ↔ v = false ∧ o = false ∧ g = false) := by
  cases v <;> cases o <;> cases g <;> simp [loeschzeitquelle]

/-- § 595 Abs 2 und 3: Ist eine Überliegezeit, nicht aber deren Dauer, durch Vertrag bestimmt, so beträgt sie vierzehn Tage; das gilt auch, wenn der Vertrag nur ein Liegegeld festsetzt (und kein Gegenteil dargetan ist). `some 0` heißt keine Überliegezeit; `none` heißt nicht angegeben (Gegenteil dargetan: Dauer offen).
    @key p595/abs2, p595/abs3 -/
def loeschUeberliegezeitTage (u : Ueberliegezeit) : Option Nat :=
  UmladungVerdeckLadezeit.ueberliegezeitTage u

/-- **Befund (§ 595 Abs 2 und 3):** Ohne bestimmte Dauer beträgt die Überliegezeit vierzehn Tage, auch beim bloßen Liegegeld; eine bestimmte Dauer geht vor; ohne Überliegezeit sind es null Tage; beim dargetanen Gegenteil ist die Dauer nicht angegeben. -/
theorem ueberliegezeit_595_gdw (u : Ueberliegezeit) :
    (loeschUeberliegezeitTage u = some 14 ↔ u = .ohneDauer ∨ u = .mitDauer 14 ∨ u = .nurLiegegeld false) ∧
    (∀ t, loeschUeberliegezeitTage (.mitDauer t) = some t) ∧ loeschUeberliegezeitTage .nichtVereinbart = some 0 ∧
    (loeschUeberliegezeitTage u = none ↔ u = .nurLiegegeld true) := by
  refine ⟨?_, fun t => rfl, rfl, ?_⟩
  · cases u with
    | nichtVereinbart => simp [loeschUeberliegezeitTage, UmladungVerdeckLadezeit.ueberliegezeitTage]
    | mitDauer t => simp [loeschUeberliegezeitTage, UmladungVerdeckLadezeit.ueberliegezeitTage]
    | ohneDauer => simp [loeschUeberliegezeitTage, UmladungVerdeckLadezeit.ueberliegezeitTage]
    | nurLiegegeld g => cases g <;> simp [loeschUeberliegezeitTage, UmladungVerdeckLadezeit.ueberliegezeitTage]
  · cases u with
    | nichtVereinbart => simp [loeschUeberliegezeitTage, UmladungVerdeckLadezeit.ueberliegezeitTage]
    | mitDauer t => simp [loeschUeberliegezeitTage, UmladungVerdeckLadezeit.ueberliegezeitTage]
    | ohneDauer => simp [loeschUeberliegezeitTage, UmladungVerdeckLadezeit.ueberliegezeitTage]
    | nurLiegegeld g => cases g <;> simp [loeschUeberliegezeitTage, UmladungVerdeckLadezeit.ueberliegezeitTage]

/-! ## § 596: Beginn der Überliegezeit -/

/-- § 596 Abs 1 und 2: Hat der Vertrag die Dauer der Löschzeit oder den Tag, mit dem sie enden soll, bestimmt (`vertraglich`), so beginnt die Überliegezeit ohne weiteres mit dem Ablauf der Löschzeit (`nachLoeschzeit`, Abs 1). Sonst beginnt sie erst, nachdem der Verfrachter dem Empfänger erklärt hat, dass die Löschzeit abgelaufen sei (Abs 2 Satz 1): ohne Erklärung nicht (`nein`); mit dem maßgeblichen Tag der Erklärung (Satz 1: Tag der Erklärung; Satz 2: erklärter Tag, ohne neue Erklärung nach Satz 3) davor `nein`, am Tag selbst `offen`, danach, wenn die Löschzeit abgelaufen ist (`nachLoeschzeit`), `ja`.
    @key p596/abs1, p596/abs2/satz1, p596/abs2/satz2, p596/abs2/satz3 -/
def ueberliegezeitBeginn (vertraglich : Bool) (nachLoeschzeit : Wertung) (massgeblicherTag : Option Datum) (tag : Datum) : Wertung :=
  UmladungVerdeckLadezeit.ueberliegezeitBegonnen vertraglich nachLoeschzeit massgeblicherTag tag

/-- **Befund (§ 596 Abs 1 und 2):** Bei vertraglicher Bestimmung beginnt die Überliegezeit ohne weiteres mit dem Ablauf der Löschzeit; sonst nie vor der Erklärung (ohne Erklärung nie), am Tag der Erklärung offen, danach mit dem Ablauf der Löschzeit; die Regel ist die des § 569 für die Ladezeit (`ueberliegezeitBegonnen`). -/
theorem ueberliegezeit_beginn_596 (n : Wertung) (t : Option Datum) (tag d : Datum) :
    ueberliegezeitBeginn true n t tag = n ∧ ueberliegezeitBeginn false n none tag = .nein ∧
    (tag.toTag < d.toTag → ueberliegezeitBeginn false n (some d) tag = .nein) ∧
    (tag.toTag = d.toTag → ueberliegezeitBeginn false n (some d) tag = .offen) ∧
    (d.toTag < tag.toTag → ueberliegezeitBeginn false n (some d) tag = n) ∧
    ueberliegezeitBeginn false n t tag = ueberliegezeitBegonnen false n t tag := by
  refine ⟨rfl, rfl, fun h => ?_, fun h => ?_, fun h => ?_, rfl⟩
  · simp [ueberliegezeitBeginn, UmladungVerdeckLadezeit.ueberliegezeitBegonnen, h]
  · simp [ueberliegezeitBeginn, UmladungVerdeckLadezeit.ueberliegezeitBegonnen, h]
  · have h1 : ¬ tag.toTag < d.toTag := by omega
    have h2 : ¬ tag.toTag = d.toTag := by omega
    simp [ueberliegezeitBeginn, UmladungVerdeckLadezeit.ueberliegezeitBegonnen, h1, h2]

/-- § 596 Abs 3: Auf die im Abs 2 erwähnten Erklärungen des Verfrachters finden die Vorschriften des § 571 Anwendung: Die Erklärung ist an keine besondere Form gebunden (`nein`, wenn sie vorliegt); gibt es keine Erklärung, sagt der Text nichts (`offen`).
    @key p596/abs3 -/
def erklaerungBesondereForm596 (erklaerung : Bool) : Wertung := if erklaerung then .nein else .offen

/-- § 596 Abs 3 (mit § 571 Satz 2): Weigert sich der Empfänger, den Empfang der Erklärung in genügender Weise zu bescheinigen, so ist der Verfrachter befugt, eine öffentliche Urkunde darüber auf Kosten des Empfängers errichten zu lassen: Die Befugnis besteht bei Erklärung und feststehender Weigerung (`ja`); sonst `offen`.
    @key p596/abs3 -/
def befugnisUrkunde596 (erklaerung : Bool) (weigerung : Wertung) : Wertung :=
  if erklaerung then nurJa weigerung else .offen

/-- **Befund (§ 596 Abs 3):** Die Erklärung ist formfrei; die Urkundenbefugnis besteht genau bei Erklärung und feststehender Weigerung, nie als `nein`. -/
theorem erklaerung_596_gdw (w : Wertung) (b : Bool) :
    erklaerungBesondereForm596 true = .nein ∧ erklaerungBesondereForm596 false = .offen ∧
    (befugnisUrkunde596 b w = .ja ↔ b = true ∧ w = .ja) ∧ befugnisUrkunde596 b w ≠ .nein := by
  refine ⟨rfl, rfl, ?_, ?_⟩
  · cases b <;> cases w <;> simp [befugnisUrkunde596, nurJa]
  · cases b <;> cases w <;> simp [befugnisUrkunde596, nurJa]

/-! ## § 597: Zählung der Tage -/

/-- Die Umstände eines Tages der Lösch- oder Überliegezeit (§ 597). -/
structure Loeschtag where
  /-- Der Tag ist ein Sonntag oder Feiertag (Tatsache; ohne Einfluss). -/
  sonntagOderFeiertag : Bool
  /-- Der Empfänger ist durch Zufall verhindert, die Ladung abzunehmen (Abs 1; ohne Einfluss, wenn nicht die Beförderung jeder Art von Ladung oder die Ausladung verhindert ist). -/
  abnahmeVerhindert : Wertung
  /-- Durch Wind und Wetter oder einen anderen Zufall ist die Beförderung nicht nur der im Schiffe befindlichen, sondern jeder Art von Ladung von dem Schiffe an das Land verhindert (Abs 2 Z 1). -/
  befoerderungJederArtVerhindert : Wertung
  /-- Durch Wind und Wetter oder einen anderen Zufall ist die Ausladung aus dem Schiffe verhindert (Abs 2 Z 2). -/
  ausladungVerhindert : Wertung

/-- § 597 Abs 1 und 2: Die Tage werden ununterbrochen fortlaufend gezählt; nicht in Ansatz kommen die Tage, an denen die Beförderung jeder Art von Ladung vom Schiff an das Land oder die Ausladung aus dem Schiffe verhindert ist. Ein Tag kommt in Ansatz (`ja`), wenn beide Verhinderungen feststehend fehlen; er kommt nicht in Ansatz (`nein`), wenn eine davon feststeht; sonst `offen`.
    @key p597/abs1, p597/abs2/satz1, p597/abs2/z1, p597/abs2/z2, p597/abs2/s1 -/
def inAnsatzLoeschen (u : Loeschtag) : Wertung :=
  Wertung.nicht (Wertung.oder u.befoerderungJederArtVerhindert u.ausladungVerhindert)

/-- **Befund (§ 597):** Ein Tag kommt in Ansatz genau, wenn weder die Beförderung jeder Art von Ladung noch die Ausladung verhindert ist; er kommt nicht in Ansatz genau, wenn eine von beiden feststehend verhindert ist. -/
theorem in_ansatz_597_gdw (u : Loeschtag) :
    (inAnsatzLoeschen u = .ja ↔ u.befoerderungJederArtVerhindert = .nein ∧ u.ausladungVerhindert = .nein) ∧
    (inAnsatzLoeschen u = .nein ↔ u.befoerderungJederArtVerhindert = .ja ∨ u.ausladungVerhindert = .ja) := by
  obtain ⟨_, a, b, c⟩ := u
  cases a <;> cases b <;> cases c <;> simp [inAnsatzLoeschen, Wertung.oder, Wertung.nicht]

/-- Entfaltet die Definition (`rfl`): Sonntage und Feiertage kommen in Ansatz; ob der Tag ein Sonntag oder Feiertag ist, geht nicht in `inAnsatzLoeschen` ein (§ 597 Abs 1: vom Text verlangte Unerheblichkeit). Keine Aussage darüber, ob das Ende der Zeit auf einem freien Tag verschoben wird (siehe Wortlautfragen). -/
theorem in_ansatz_sonntag_feiertag_597 (u : Loeschtag) (b : Bool) :
    inAnsatzLoeschen { u with sonntagOderFeiertag := b } = inAnsatzLoeschen u := rfl

/-- Entfaltet die Definition (`rfl`): Die Verhinderung nur der Abnahme geht nicht in `inAnsatzLoeschen` ein; der Tag kommt dennoch in Ansatz, solange nicht die Beförderung jeder Art von Ladung oder die Ausladung verhindert ist (§ 597 Abs 1, vom Text verlangte Unerheblichkeit). -/
theorem in_ansatz_abnahme_597 (u : Loeschtag) (w : Wertung) :
    inAnsatzLoeschen { u with abnahmeVerhindert := w } = inAnsatzLoeschen u := rfl

/-- Wie viele Tage der Reihe in Ansatz kommen: die Zahl der sicher in Ansatz kommenden Tage und die Zahl der möglicherweise (nicht feststehend ausgenommenen) in Ansatz kommenden Tage (§ 597).
    @key p597/abs1 -/
def tageInAnsatzLoeschen (tage : List Loeschtag) : Nat × Nat :=
  ((tage.filter fun u => inAnsatzLoeschen u == .ja).length, (tage.filter fun u => inAnsatzLoeschen u != .nein).length)

/-- **Befund (§ 597):** Die sicheren Tage sind nie mehr als die möglichen; ein vorangestellter Tag mit feststehender Verhinderung (`inAnsatzLoeschen u = .nein`) ändert keine der beiden Zahlen, ein vorangestellter sicherer Tag erhöht beide um eins. -/
theorem tage_in_ansatz_597_spanne (tage : List Loeschtag) :
    (tageInAnsatzLoeschen tage).1 ≤ (tageInAnsatzLoeschen tage).2 ∧
    (∀ u, inAnsatzLoeschen u = .nein → tageInAnsatzLoeschen (u :: tage) = tageInAnsatzLoeschen tage) ∧
    (∀ u, inAnsatzLoeschen u = .ja → tageInAnsatzLoeschen (u :: tage) =
      ((tageInAnsatzLoeschen tage).1 + 1, (tageInAnsatzLoeschen tage).2 + 1)) := by
  refine ⟨?_, fun u hu => ?_, fun u hu => ?_⟩
  · unfold tageInAnsatzLoeschen
    simp only
    induction tage with
    | nil => simp
    | cons u t ih =>
      cases h : inAnsatzLoeschen u <;> simp [h, List.length_cons] <;> omega
  · simp [tageInAnsatzLoeschen, hu]
  · simp [tageInAnsatzLoeschen, hu]

/-! ## Zeitrechnung: Ende der Löschzeit und der Überliegezeit (§ 594 Abs 3, § 595 Abs 2, § 596, § 597 Abs 2) -/

/-- Wie viele Tage der Löschzeit oder der Überliegezeit nach § 597 Abs 2 nicht in Ansatz kommen: mindestens (feststehend ausgenommene Tage) und höchstens (feststehend oder möglicherweise ausgenommene Tage). Jeder ausgenommene Tag schiebt das Ende der Zeit um einen Tag hinaus. -/
structure AusgenommeneTage where
  mindestens : Nat
  hoechstens : Nat
  deriving DecidableEq, Repr

/-- § 597 Abs 2: Aus den Tagen der Zeit (von ihrem Beginn bis zum Prüftag) die Zahl der ausgenommenen Tage: mindestens die Tage mit feststehender Verhinderung der Beförderung jeder Art von Ladung oder der Ausladung, höchstens zusätzlich die offenen Tage.
    @key p597/abs2/satz1, p597/abs2/z1, p597/abs2/z2 -/
def ausgenommeneTageLoeschen (tage : List Loeschtag) : AusgenommeneTage :=
  ⟨tage.length - (tageInAnsatzLoeschen tage).2, tage.length - (tageInAnsatzLoeschen tage).1⟩

/-- **Befund (§ 597 Abs 2):** Mindestens ausgenommene Tage sind nie mehr als höchstens ausgenommene; ohne Tage ist nichts ausgenommen. -/
theorem ausgenommene_597_spanne (tage : List Loeschtag) :
    (ausgenommeneTageLoeschen tage).mindestens ≤ (ausgenommeneTageLoeschen tage).hoechstens ∧
    ausgenommeneTageLoeschen [] = ⟨0, 0⟩ := by
  refine ⟨?_, by decide⟩
  have h := (tage_in_ansatz_597_spanne tage).1
  simp only [ausgenommeneTageLoeschen]
  omega

/-- Das Ende der Zeit als `Ende` der Grundlagen aus zwei benannten Lesarten: das früheste rechnerische Ende (Lesart a, reiner Zeitablauf: `Fristfunktion.zeitablauf`, das Ende ist das rechnerische) und das späteste rechnerische Ende (Lesart b, Handlungsfrist nach der Voreinstellung des Zivilrechts: `Fristfunktion.zivilrecht`, das Ende rückt auf den nächsten Werktag, Karfreitag offen). Stimmen beide überein, steht das Ende fest, sonst ist es `offen` dazwischen. Der Text ordnet keine der beiden Lesarten an.
    @key p594/abs3, p596/abs1 -/
def endeLesarten (frueherRechnerisch spaeterRechnerisch : Tag) : Ende :=
  Ende.aus (Fristfunktion.zeitablauf.ende (argKalender .offen) frueherRechnerisch).frueh
    (Fristfunktion.zivilrecht.ende (argKalender .offen) spaeterRechnerisch).spaet

/-- § 594 Abs 3 mit § 597 Abs 2: Der letzte Tag der Löschzeit bei `tage` Tagen und `ausgenommen` nicht in Ansatz kommenden Tagen, rechnerisch ohne Verschiebung auf einen Werktag: Der Beginntag zählt als erster Tag (Ende = Beginntag + Dauer − 1 + ausgenommene Tage; Lesart des Modells, siehe Wortlautfragen). Bei null Tagen gibt es kein Ende.
    @key p594/abs3 -/
def loeschzeitEndeRechnerisch (anzeige : Datum) (tage ausgenommen : Nat) : Option Datum :=
  if tage = 0 then none
  else some ((loeschzeitBeginn anzeige).plusTage (tage - 1 + ausgenommen))

/-- § 594 Abs 3 mit § 597 Abs 2: Das Ende der Löschzeit als `Ende`: früheste Lesart mit den mindestens ausgenommenen Tagen ohne Verschiebung, späteste mit den höchstens ausgenommenen Tagen und Verschiebung nach der Voreinstellung des Zivilrechts (`endeLesarten`); dazwischen offen. Bei null Tagen gibt es kein Ende.
    @key p594/abs3 -/
def loeschzeitEnde (anzeige : Datum) (tage : Nat) (a : AusgenommeneTage) : Option Ende :=
  match loeschzeitEndeRechnerisch anzeige tage a.mindestens, loeschzeitEndeRechnerisch anzeige tage a.hoechstens with
  | some frueh, some spaet => some (endeLesarten frueh.toTag spaet.toTag)
  | _, _ => none

/-- Ist die Löschzeit (Dauer `tage` ab der Anzeige, mit den ausgenommenen Tagen) am angegebenen Tag abgelaufen? Beide Lesarten zur Fristfunktion des Endes werden gerechnet (`loeschzeitEnde`); stimmen sie nicht überein, ist es `offen`. Bei null Tagen sagt der Text nichts (`offen`).
    @key p594/abs3 -/
def nachAblaufLoeschzeit (anzeige : Datum) (tage : Nat) (a : AusgenommeneTage) (tag : Datum) : Wertung :=
  match loeschzeitEnde anzeige tage a with
  | none => .offen
  | some e => Wertung.nicht (e.rechtzeitig tag.toTag)

/-- Läuft die Löschzeit am angegebenen Tag? `nein` vor ihrem Beginn (dem Tag nach der Anzeige), sonst das Gegenteil des Ablaufs. -/
def loeschzeitLaeuft (anzeige : Datum) (tage : Nat) (a : AusgenommeneTage) (tag : Datum) : Wertung :=
  if tag.toTag < (loeschzeitBeginn anzeige).toTag then .nein else Wertung.nicht (nachAblaufLoeschzeit anzeige tage a tag)

/-- § 595 Abs 2 und § 596 Abs 1 mit § 597 Abs 2: Das Ende der Überliegezeit als `Ende`: `tage` Tage nach dem Ende der Löschzeit (die Überliegezeit beginnt am Tag nach dem Ablauf der Löschzeit), mit den in der Überliegezeit ausgenommenen Tagen; früheste Lesart aus dem frühesten Ende der Löschzeit und den mindestens ausgenommenen Tagen ohne Verschiebung, späteste aus dem spätesten Ende der Löschzeit und den höchstens ausgenommenen Tagen mit Verschiebung (`endeLesarten`); ist die Dauer nicht angegeben (`none`), gibt es kein Ende.
    @key p595/abs2, p597/abs2/satz1 -/
def ueberliegezeitEndeLoeschen (loeschzeit : Ende) (tage : Option Nat) (a : AusgenommeneTage) : Option Ende :=
  tage.map fun t => endeLesarten (loeschzeit.frueh + t + a.mindestens) (loeschzeit.spaet + t + a.hoechstens)

/-- § 594 Abs 5 Satz 2 mit § 596: Liegt der Tag in der Überliegezeit? Sie hat begonnen (`begonnen`, aus `ueberliegezeitBeginn`) und sie ist am Tag noch nicht beendet (bis zum frühesten möglichen Ende `ja`, nach dem spätesten `nein`, dazwischen `offen`); ohne Ende (Dauer nicht angegeben) `offen`.
    @key p594/abs5/satz2 -/
def inUeberliegezeitLoeschen (begonnen : Wertung) (ende : Option Ende) (tag : Datum) : Wertung :=
  match ende with
  | none => .offen
  | some e => Wertung.und begonnen (e.rechtzeitig tag.toTag)

/-- **Beispiele (§ 597 Abs 2, Ende der Löschzeit und der Überliegezeit):** Anzeige am Montag, 14. 12. 2026, sechs Tage Löschzeit ab 15. 12.: Ohne ausgenommene Tage endet sie rechnerisch am Sonntag, 20. 12. (am 21. 12. in der Schwebe). Ist ein Tag sicher ausgenommen (Wind und Wetter), endet sie am Montag, 21. 12. (Werktag): am 21. 12. läuft sie noch, am 22. 12. nicht mehr; ohne ausgenommene Tage ist am 21. 12. offen, ob sie noch läuft. Ist ein Tag nur möglicherweise ausgenommen, ist am 21. 12. offen, ob die Zeit noch läuft, am 22. 12. nicht mehr. Überliegezeit von vierzehn Tagen nach dem Ende der Löschzeit am 21. 12.: Das Ende ist der 4. 1. 2027 (Montag); die Tage in der Überliegezeit hängen vom Ende ab. Mit in der Überliegezeit ausgenommenen Tagen verschiebt sich das Ende ebenso (ein sicher ausgenommener Tag: 5. 1. 2027, ein möglicherweise ausgenommener: zwischen 4. und 5. 1.). Das Liegegeld hängt am Ende der Überliegezeit. -/
theorem ausgenommene_tage_beispiele :
    nachAblaufLoeschzeit ⟨2026, 12, 14⟩ 6 ⟨0, 0⟩ ⟨2026, 12, 21⟩ = .offen ∧
    loeschzeitLaeuft ⟨2026, 12, 14⟩ 6 ⟨1, 1⟩ ⟨2026, 12, 21⟩ = .ja ∧ loeschzeitLaeuft ⟨2026, 12, 14⟩ 6 ⟨1, 1⟩ ⟨2026, 12, 22⟩ = .nein ∧
    loeschzeitLaeuft ⟨2026, 12, 14⟩ 6 ⟨0, 1⟩ ⟨2026, 12, 20⟩ = .ja ∧ loeschzeitLaeuft ⟨2026, 12, 14⟩ 6 ⟨0, 1⟩ ⟨2026, 12, 21⟩ = .offen ∧
    loeschzeitLaeuft ⟨2026, 12, 14⟩ 6 ⟨0, 1⟩ ⟨2026, 12, 22⟩ = .nein ∧
    loeschzeitLaeuft ⟨2026, 12, 14⟩ 6 ⟨0, 0⟩ ⟨2026, 12, 21⟩ = .offen ∧
    loeschzeitEndeRechnerisch ⟨2026, 12, 14⟩ 6 1 = some ⟨2026, 12, 21⟩ ∧ loeschzeitEndeRechnerisch ⟨2026, 12, 14⟩ 0 3 = none ∧
    nachAblaufLoeschzeit ⟨2026, 12, 14⟩ 0 ⟨1, 1⟩ ⟨2026, 12, 21⟩ = .offen ∧
    ausgenommeneTageLoeschen [⟨true, .nein, .nein, .nein⟩, ⟨false, .nein, .ja, .nein⟩, ⟨false, .nein, .nein, .ja⟩, ⟨false, .nein, .offen, .nein⟩] = ⟨2, 3⟩ ∧
    (ueberliegezeitEndeLoeschen (endeLesarten (Datum.toTag ⟨2026, 12, 21⟩) (Datum.toTag ⟨2026, 12, 21⟩)) (some 14) ⟨0, 0⟩).map (fun e => e.frueh) =
      some (Datum.toTag ⟨2027, 1, 4⟩) ∧
    (ueberliegezeitEndeLoeschen (endeLesarten (Datum.toTag ⟨2026, 12, 20⟩) (Datum.toTag ⟨2026, 12, 20⟩)) (some 14) ⟨0, 0⟩).map (fun e => (e.frueh, e.spaet)) =
      some (Datum.toTag ⟨2027, 1, 3⟩, Datum.toTag ⟨2027, 1, 4⟩) ∧
    (ueberliegezeitEndeLoeschen (endeLesarten (Datum.toTag ⟨2026, 12, 21⟩) (Datum.toTag ⟨2026, 12, 21⟩)) (some 14) ⟨1, 1⟩).map (fun e => (e.frueh, e.spaet)) =
      some (Datum.toTag ⟨2027, 1, 5⟩, Datum.toTag ⟨2027, 1, 5⟩) ∧
    (ueberliegezeitEndeLoeschen (endeLesarten (Datum.toTag ⟨2026, 12, 21⟩) (Datum.toTag ⟨2026, 12, 21⟩)) (some 14) ⟨0, 1⟩).map (fun e => (e.frueh, e.spaet)) =
      some (Datum.toTag ⟨2027, 1, 4⟩, Datum.toTag ⟨2027, 1, 5⟩) ∧
    ueberliegezeitEndeLoeschen (endeLesarten (Datum.toTag ⟨2026, 12, 21⟩) (Datum.toTag ⟨2026, 12, 21⟩)) none ⟨0, 0⟩ = none ∧
    inUeberliegezeitLoeschen .ja ((ueberliegezeitEndeLoeschen (endeLesarten (Datum.toTag ⟨2026, 12, 20⟩) (Datum.toTag ⟨2026, 12, 20⟩)) (some 14) ⟨0, 0⟩)) ⟨2027, 1, 3⟩ = .ja ∧
    inUeberliegezeitLoeschen .ja ((ueberliegezeitEndeLoeschen (endeLesarten (Datum.toTag ⟨2026, 12, 20⟩) (Datum.toTag ⟨2026, 12, 20⟩)) (some 14) ⟨0, 0⟩)) ⟨2027, 1, 4⟩ = .offen ∧
    inUeberliegezeitLoeschen .ja ((ueberliegezeitEndeLoeschen (endeLesarten (Datum.toTag ⟨2026, 12, 20⟩) (Datum.toTag ⟨2026, 12, 20⟩)) (some 14) ⟨0, 0⟩)) ⟨2027, 1, 5⟩ = .nein ∧
    inUeberliegezeitLoeschen .nein ((ueberliegezeitEndeLoeschen (endeLesarten (Datum.toTag ⟨2026, 12, 20⟩) (Datum.toTag ⟨2026, 12, 20⟩)) (some 14) ⟨0, 0⟩)) ⟨2027, 1, 3⟩ = .nein ∧
    inUeberliegezeitLoeschen .ja none ⟨2027, 1, 3⟩ = .offen := by
  decide +kernel

/-- **Beispiele zur Löschzeit (§§ 594 bis 596):** Anzeige am Montag, 14. 12. 2026: Die Löschzeit beginnt am 15. 12.; bei sechs Tagen endet sie rechnerisch am Sonntag, 20. 12., läuft am 19. 12. (`ja`), ist am 21. 12. in der Schwebe (`offen`: das Ende auf dem Sonntag rückt vielleicht auf Montag) und am 22. 12. abgelaufen (`nein`: läuft nicht mehr); bei zwei Tagen endet sie am Mittwoch, 16. 12. (Werktag), sodass sie am 17. 12. feststehend nicht mehr läuft. Feiertag (Dienstag, 8. 12. 2026): Anzeige am 2. 12., sechs Tage, Ende am 8. 12.; am 9. 12. offen (Ende nach Verschiebung), am 10. 12. abgelaufen. Das Ende der Überliegezeit und die Ausnahme von Tagen stehen in `ausgenommene_tage_beispiele`. -/
theorem loeschzeit_beispiele :
    loeschzeitBeginn ⟨2026, 12, 14⟩ = ⟨2026, 12, 15⟩ ∧
    loeschzeitEndeRechnerisch ⟨2026, 12, 14⟩ 6 0 = some ⟨2026, 12, 20⟩ ∧ loeschzeitEndeRechnerisch ⟨2026, 12, 14⟩ 1 0 = some ⟨2026, 12, 15⟩ ∧
    loeschzeitEndeRechnerisch ⟨2026, 12, 14⟩ 0 0 = none ∧
    loeschzeitLaeuft ⟨2026, 12, 14⟩ 6 ⟨0, 0⟩ ⟨2026, 12, 14⟩ = .nein ∧
    loeschzeitLaeuft ⟨2026, 12, 14⟩ 6 ⟨0, 0⟩ ⟨2026, 12, 19⟩ = .ja ∧
    loeschzeitLaeuft ⟨2026, 12, 14⟩ 6 ⟨0, 0⟩ ⟨2026, 12, 21⟩ = .offen ∧
    loeschzeitLaeuft ⟨2026, 12, 14⟩ 6 ⟨0, 0⟩ ⟨2026, 12, 22⟩ = .nein ∧
    loeschzeitLaeuft ⟨2026, 12, 14⟩ 0 ⟨0, 0⟩ ⟨2026, 12, 16⟩ = .offen ∧
    loeschzeitLaeuft ⟨2026, 12, 14⟩ 2 ⟨0, 0⟩ ⟨2026, 12, 15⟩ = .ja ∧ loeschzeitLaeuft ⟨2026, 12, 14⟩ 2 ⟨0, 0⟩ ⟨2026, 12, 16⟩ = .ja ∧
    loeschzeitLaeuft ⟨2026, 12, 14⟩ 2 ⟨0, 0⟩ ⟨2026, 12, 17⟩ = .nein ∧
    loeschzeitEndeRechnerisch ⟨2026, 12, 2⟩ 6 0 = some ⟨2026, 12, 8⟩ ∧
    loeschzeitLaeuft ⟨2026, 12, 2⟩ 6 ⟨0, 0⟩ ⟨2026, 12, 8⟩ = .ja ∧ loeschzeitLaeuft ⟨2026, 12, 2⟩ 6 ⟨0, 0⟩ ⟨2026, 12, 9⟩ = .offen ∧
    loeschzeitLaeuft ⟨2026, 12, 2⟩ 6 ⟨0, 0⟩ ⟨2026, 12, 10⟩ = .nein ∧
    nachAblaufLoeschzeit ⟨2026, 12, 14⟩ 6 ⟨0, 0⟩ ⟨2026, 12, 21⟩ = .offen ∧ nachAblaufLoeschzeit ⟨2026, 12, 14⟩ 0 ⟨0, 0⟩ ⟨2026, 12, 21⟩ = .offen ∧
    ueberliegezeitBeginn false .ja none ⟨2026, 12, 30⟩ = .nein ∧
    ueberliegezeitBeginn false .ja (some ⟨2026, 12, 20⟩) ⟨2026, 12, 19⟩ = .nein ∧
    ueberliegezeitBeginn false .ja (some ⟨2026, 12, 20⟩) ⟨2026, 12, 20⟩ = .offen ∧
    ueberliegezeitBeginn false .ja (some ⟨2026, 12, 20⟩) ⟨2026, 12, 22⟩ = .ja ∧
    ueberliegezeitBeginn false .nein (some ⟨2026, 12, 20⟩) ⟨2026, 12, 22⟩ = .nein ∧
    ueberliegezeitBeginn true .ja none ⟨2026, 12, 30⟩ = .ja ∧ ueberliegezeitBeginn true .nein none ⟨2026, 12, 30⟩ = .nein := by
  decide +kernel

/-- **Beispiele (§§ 592 bis 597, ohne Löschzeit):** Löschplatz mit zwei Empfängern (derselbe Platz, verschiedene Plätze, einer ohne Anweisung), nicht rechtzeitig, nicht gestattet, offene Wertungen; Kosten der Löschung; Anzeige; Wartepflicht, Vergütung und Liegegeld; Quelle und Dauer; Zählung der Tage von vier Tagen (einer frei, einer mit verhinderter Beförderung, einer mit verhinderter Ausladung, einer offen). -/
theorem loeschplatz_kosten_beispiele :
    loeschplatz [some "Kai 3"] .ja .ja .ja .ja = .angewiesen "Kai 3" ∧
    loeschplatz [some "Kai 3", some "Kai 3"] .ja .ja .ja .ja = .angewiesen "Kai 3" ∧
    loeschplatz [some "Kai 3", some "Kai 4"] .ja .ja .ja .ja = .ortsueblicherLoeschungsplatz ∧
    loeschplatz [some "Kai 3", none] .ja .ja .ja .ja = .offen ∧
    loeschplatz [some "Kai 3", none] .nein .ja .ja .ja = .ortsueblicherLoeschungsplatz ∧
    loeschplatz [some "Kai 3"] .nein .ja .ja .ja = .ortsueblicherLoeschungsplatz ∧
    loeschplatz [some "Kai 3"] .ja .nein .ja .ja = .ortsueblicherLoeschungsplatz ∧
    loeschplatz [some "Kai 3"] .ja .ja .nein .ja = .ortsueblicherLoeschungsplatz ∧
    loeschplatz [some "Kai 3"] .ja .ja .ja .nein = .ortsueblicherLoeschungsplatz ∧
    loeschplatz [some "Kai 3"] .offen .ja .ja .ja = .offen ∧ loeschplatz [some "Kai 3"] .ja .offen .ja .ja = .offen ∧
    loeschplatz [] .ja .ja .ja .ja = .offen ∧
    loeschkosten .ausladungAusDemSchiff ⟨.nein, false, .offen, .nein⟩ = .verfrachter ∧
    loeschkosten .uebrigeKostenDerLoeschung ⟨.nein, false, .offen, .nein⟩ = .ladungsempfaenger ∧
    loeschkosten .ausladungAusDemSchiff ⟨.ja, false, .offen, .nein⟩ = .anderesBestimmt ∧
    loeschkosten .uebrigeKostenDerLoeschung ⟨.nein, true, .ja, .nein⟩ = .anderesBestimmt ∧
    loeschkosten .uebrigeKostenDerLoeschung ⟨.nein, true, .nein, .ja⟩ = .ladungsempfaenger ∧
    loeschkosten .ausladungAusDemSchiff ⟨.nein, false, .nein, .ja⟩ = .anderesBestimmt ∧
    loeschkosten .ausladungAusDemSchiff ⟨.nein, false, .nein, .offen⟩ = .offen ∧
    anzeigepflichtLoeschbereit .schiffImGanzen true = .ja ∧ anzeigepflichtLoeschbereit .schiffImGanzen false = .offen ∧
    anzeigepflichtLoeschbereit .stueckgueter true = .offen ∧
    anzeigeweg true = .anDenEmpfaenger ∧ anzeigeweg false = .oeffentlicheBekanntmachung ∧
    wartepflichtUeberLoeschzeit .nichtVereinbart = .nein ∧ wartepflichtUeberLoeschzeit .ohneDauer = .offen ∧
    wartepflichtUeberLoeschzeit (.nurLiegegeld true) = .offen ∧
    verguetungFuerLoeschzeit .nein = .nein ∧ verguetungFuerLoeschzeit .ja = .offen ∧ verguetungFuerLoeschzeit .offen = .offen ∧
    liegegeldAnspruchLoeschen (.mitDauer 5) .ja = .ja ∧ liegegeldAnspruchLoeschen (.mitDauer 5) .nein = .offen ∧
    liegegeldAnspruchLoeschen .nichtVereinbart .ja = .offen ∧ liegegeldAnspruchLoeschen (.nurLiegegeld false) .ja = .ja ∧
    liegegeldHoehe (.vertrag 5000) = some 5000 ∧ liegegeldHoehe .billigesErmessen = none ∧
    ruecksichtLoeschen .billigesErmessen .heuerbetraege = .ja ∧ ruecksichtLoeschen (.vertrag 5000) .heuerbetraege = .offen ∧
    loeschzeitquelle true true true = .vertrag ∧ loeschzeitquelle false true true = .verordnung ∧
    loeschzeitquelle false false true = .ortsgebrauch ∧ loeschzeitquelle false false false = .angemesseneFrist ∧
    loeschUeberliegezeitTage .ohneDauer = some 14 ∧ loeschUeberliegezeitTage (.mitDauer 3) = some 3 ∧
    loeschUeberliegezeitTage .nichtVereinbart = some 0 ∧ loeschUeberliegezeitTage (.nurLiegegeld false) = some 14 ∧
    loeschUeberliegezeitTage (.nurLiegegeld true) = none ∧
    erklaerungBesondereForm596 true = .nein ∧ erklaerungBesondereForm596 false = .offen ∧
    befugnisUrkunde596 true .ja = .ja ∧ befugnisUrkunde596 true .offen = .offen ∧ befugnisUrkunde596 false .ja = .offen ∧
    inAnsatzLoeschen ⟨true, .nein, .nein, .nein⟩ = .ja ∧ inAnsatzLoeschen ⟨false, .ja, .nein, .nein⟩ = .ja ∧
    inAnsatzLoeschen ⟨false, .nein, .ja, .nein⟩ = .nein ∧ inAnsatzLoeschen ⟨false, .nein, .nein, .ja⟩ = .nein ∧
    inAnsatzLoeschen ⟨false, .nein, .offen, .nein⟩ = .offen ∧
    tageInAnsatzLoeschen [⟨true, .nein, .nein, .nein⟩, ⟨false, .nein, .ja, .nein⟩, ⟨false, .nein, .nein, .ja⟩,
      ⟨false, .nein, .offen, .nein⟩] = (1, 2) := by
  decide +kernel

/-- **Beispiele (§ 594 Abs 4, § 595 Abs 3):** Ob eine Überliegezeit vereinbart ist: nicht vereinbart `nein`; mit Dauer oder ohne Dauer `ja`; bloßes Liegegeld `ja` (Vermutung), solange das Gegenteil nicht dargetan ist, sonst `offen`; daraus die Wartepflicht (bei fehlender Vereinbarung `nein`, sonst `offen`). -/
theorem ueberliegezeit_595_vermutung_beispiele :
    loeschUeberliegezeitVereinbart .nichtVereinbart = .nein ∧ loeschUeberliegezeitVereinbart (.mitDauer 3) = .ja ∧
    loeschUeberliegezeitVereinbart .ohneDauer = .ja ∧ loeschUeberliegezeitVereinbart (.nurLiegegeld false) = .ja ∧
    loeschUeberliegezeitVereinbart (.nurLiegegeld true) = .offen ∧
    wartepflichtUeberLoeschzeit .nichtVereinbart = .nein ∧ wartepflichtUeberLoeschzeit (.nurLiegegeld true) = .offen ∧
    wartepflichtUeberLoeschzeit (.nurLiegegeld false) = .offen := by
  decide +kernel

end AustrianLawLean.UGB.LoeschplatzLoeschzeitUeberliegezeit
