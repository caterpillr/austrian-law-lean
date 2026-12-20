import AustrianLawLean.StPO.ZeugenAussagepflichtBefreiung
import AustrianLawLean.StPO.Akteneinsicht
import AustrianLawLean.StGB.Beguenstigung

/-!
# Durchführung der Zeugenvernehmung, anonyme Aussage und Gegenüberstellung (§§ 160, 161, 162, 163 StPO)

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 160 (`NOR40221673`), § 161 (`NOR40173767`), § 162 (`NOR40050621`), § 163 (`NOR40181043`).

Das Modul rechnet, **wie der Zeuge zu vernehmen ist, wann eine Vertrauensperson anwesend sein darf oder auszuschließen ist** (§ 160), **den Ablauf der Vernehmung und welche Fragen unzulässig sind** (§ 161), **wann einem Zeugen gestattet werden kann, Fragen zur Person nicht zu beantworten, und wann er sein Aussehen ändern, aber sein Gesicht nicht verhüllen darf** (§ 162) sowie **wie Gegenüberstellung, Wiedererkennen und Konfrontation ablaufen** (§ 163). Es bindet sich an `StPO.ZeugenAussagepflichtBefreiung` (Begriff des Zeugen), `StPO.Akteneinsicht` (die in § 51 Abs 2 genannte Gefahr nach § 162) und `StGB.Beguenstigung` (§ 301 Abs 2 StGB).

Zitate:
* **§ 160 StPO:**
  * § 160 Abs 1 Satz 1: „In der Regel ist jeder Zeuge einzeln und in Abwesenheit der Verfahrensbeteiligten und anderer Zeugen zu vernehmen.“
  * § 160 Abs 1 Satz 2: „Personen, die durch Krankheit oder Gebrechlichkeit oder aus anderen berücksichtigungswürdigen Umständen verhindert sind, eine Ladung zu befolgen, können in ihrer Wohnung oder an ihrem sonstigen Aufenthaltsort gehört werden.“
  * § 160 Abs 2 Satz 1: „Auf Verlangen des Zeugen ist einer Person seines Vertrauens die Anwesenheit bei der Vernehmung zu gestatten.“
  * § 160 Abs 2 Satz 2: „Auf dieses Recht ist in der Ladung hinzuweisen.“
  * § 160 Abs 2 Satz 3: „Als Vertrauensperson kann ausgeschlossen werden, wer der Mitwirkung an der Straftat verdächtig ist, wer als Zeuge vernommen wurde oder werden soll und wer sonst am Verfahren beteiligt ist oder besorgen lässt, dass seine Anwesenheit den Zeugen an einer freien und vollständigen Aussage beeinflussen könnte.“
  * § 160 Abs 2 Satz 4: „Vertrauenspersonen sind zur Verschwiegenheit über ihre Wahrnehmungen im Zuge der Vernehmung verpflichtet (§ 301 Abs. 2 StGB).“
  * § 160 Abs 3: „Der Vernehmung einer Person, die psychisch krank oder vergleichbar in ihrer Entscheidungsfähigkeit beschränkt ist oder die das vierzehnte Lebensjahr noch nicht zurückgelegt hat, ist jedenfalls eine Person ihres Vertrauens beizuziehen.“
* **§ 161 StPO:**
  * § 161 Abs 1 Satz 1: „Der Zeuge ist vor Beginn der Vernehmung zu ermahnen, richtig und vollständig auszusagen.“
  * § 161 Abs 1 Satz 2: „Sodann ist er über Vor- und Familienname, Geburtsort und -datum, Beruf und Wohnort oder eine sonstige zur Ladung geeignete Anschrift sowie über sein Verhältnis zum Beschuldigten zu befragen.“
  * § 161 Abs 1 Satz 3: „Im Falle der Anwesenheit anderer Personen ist darauf zu achten, dass die persönlichen Verhältnisse des Zeugen möglichst nicht öffentlich bekannt werden.“
  * § 161 Abs 2 Satz 1: „Danach ist der Zeuge um eine zusammenhängende Darstellung seiner Wahrnehmungen zu ersuchen.“
  * § 161 Abs 2 Satz 2: „Sodann sind allfällige Unklarheiten oder Widersprüche aufzuklären.“
  * § 161 Abs 3 Satz 1: „Fragen, mit denen dem Zeugen Umstände vorgehalten werden, die erst durch seine Antwort festgestellt werden sollen, dürfen nur dann gestellt werden, wenn dies zum Verständnis des Zusammenhanges erforderlich ist; solche Fragen und die darauf gegebenen Antworten sind wörtlich zu protokollieren.“
  * § 161 Abs 3 Satz 2: „Fragen nach allfälligen strafgerichtlichen Verfahren gegen den Zeugen und nach deren Ausgang sowie Fragen nach Umständen aus dem höchstpersönlichen Lebensbereich des Zeugen dürfen nicht gestellt werden, es sei denn, dass dies nach den besonderen Umständen des Falles unerlässlich ist.“
* **§ 162 StPO:**
  * § 162 Satz 1: „Ist auf Grund bestimmter Tatsachen zu befürchten, dass der Zeuge sich oder einen Dritten durch die Bekanntgabe des Namens und anderer Angaben zur Person (§ 161 Abs. 1) oder durch Beantwortung von Fragen, die Rückschlüsse darauf zulassen, einer ernsten Gefahr für Leben, Gesundheit, körperliche Unversehrtheit oder Freiheit aussetzen würde, so kann ihm gestattet werden, solche Fragen nicht zu beantworten.“
  * § 162 Satz 2: „In diesem Fall ist auch zulässig, dass der Zeuge seine äußere Erscheinung derart verändert, dass er nicht wieder erkannt werden kann.“
  * § 162 Satz 3: „Es ist ihm jedoch nicht gestattet, sein Gesicht derart zu verhüllen, dass sein Mienenspiel nicht soweit wahrgenommen werden kann, als dies für die Beurteilung der Glaubwürdigkeit seiner Aussage unerlässlich ist.“
* **§ 163 StPO:**
  * § 163 Abs 1 Satz 1: „Einem Zeugen können mehrere Personen – offen oder verdeckt – gegenübergestellt werden, unter denen sich eine befindet, die verdächtig ist.“
  * § 163 Abs 1 Satz 2: „Zuvor ist der Zeuge aufzufordern, zur Unterscheidung erforderliche Kennzeichen des Verdächtigen zu beschreiben; dieser Beschreibung haben die gegenübergestellten Personen möglichst ähnlich zu sein.“
  * § 163 Abs 1 Satz 3: „Sodann ist der Zeuge zur Angabe darüber aufzufordern, ob er eine Person erkenne und auf Grund welcher Umstände dies der Fall sei.“
  * § 163 Abs 1 Satz 4: „Dieser Vorgang ist zu protokollieren und kann durch geeignete bildgebende Verfahren unterstützt werden.“
  * § 163 Abs 2 Satz 1: „Gleiches gilt bei der Einsicht in Lichtbilder und der Anhörung von Stimmproben.“
  * § 163 Abs 2 Satz 2: „Auch wenn der Zeuge Gegenstände wieder erkennen soll, die als Beweismittel von Bedeutung sind, ist er zunächst aufzufordern, diesen Gegenstand und gegebenenfalls seine Unterscheidungsmerkmale zu beschreiben.“
  * § 163 Abs 3 Satz 1: „Im Übrigen ist eine Konfrontation des Beschuldigten oder eines Zeugen mit anderen Zeugen oder Beschuldigten zulässig, wenn die jeweiligen Aussagen in erheblichen Umständen von einander abweichen und anzunehmen ist, dass die Aufklärung der Widersprüche dadurch gefördert werden kann.“
  * § 163 Abs 3 Satz 2: „Die einander gegenüber gestellten Personen sind über jeden einzelnen Umstand ihrer von einander abweichenden oder einander widersprechenden Aussagen besonders zu vernehmen; die beiderseitigen Antworten sind zu protokollieren.“
  * § 163 Abs 4: „Sofern der Beschuldigte zur Gegenüberstellung beigezogen wird, ist auch seinem Verteidiger Gelegenheit zur Teilnahme zu geben.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 20. Dezember 2026, Justiz, mit Text, erste 10 Treffer je Paragraph (§ 160: 12 Treffer, § 161: 3 Treffer, § 162: 10 Treffer, § 163: 9 Treffer). Nicht abgefragt: VwGH und VfGH. Mehr als zehn Treffer: § 160 (2 Rechtssätze nicht abgefragt). Die Rechtssätze zu § 160 und zu § 162 betreffen zum großen Teil die frühere Zählung (§ 160 alt: Zwangsmittel gegen Zeugen, heute §§ 93 ff; § 162 alt: Vernehmung im Ermittlungsverfahren, heute §§ 160 bis 162; § 163 alt: Dolmetscher, heute § 56 und §§ 126 ff). Rechtssätze zur früheren Gliederung stehen hier nur, soweit sie im Wortlaut dem heutigen Paragraphen entsprechen.
* § 160, OGH **RS0109957** (`ECLI:AT:OGH0002:1998:RS0109957`, 14Os161/97; 1998-03-24): »Der Antrag, jemanden als Vertrauensperson eines Zeugen auszuschließen (§§ 230 Abs 2 dritter Satz, 162 Abs 2 dritter Satz StPO) ist abzuweisen, wenn er eines sachlich begründeten Substrates für die Sorge entbehrt, daß dessen Gegenwart den Zeugen bei der Ablegung einer freien und vollständigen Aussage in einem Maß beeinflussen könnte, die das mit der Anwesenheit von Vertrauenspersonen in der Regel verbundene übersteigt.« Der Antrag, jemanden als Vertrauensperson auszuschließen, ist abzuweisen, wenn er eines sachlich begründeten Substrates für die Sorge entbehrt, dass dessen Gegenwart den Zeugen bei der Ablegung einer freien und vollständigen Aussage in einem Maß beeinflusst, das das mit der Anwesenheit von Vertrauenspersonen in der Regel Verbundene übersteigt (`ausschlussDerVertrauensperson`; nennt § 162 Abs 2 Satz 3 alt, heute § 160 Abs 2 Satz 3).
* § 161, OGH **RS0124026** (`ECLI:AT:OGH0002:2008:RS0124026`, 11Os110/08y; 2008-09-16): »Fragen, mit denen einem Beschuldigten oder Zeugen Umstände vorgehalten werden, die erst durch seine Antwort festgestellt werden sollen, dürfen nur dann gestellt werden, wenn dies zum Verständnis des Zusammenhangs erforderlich ist - sie sind also keineswegs verboten, allerdings sind solche Fragen und die darauf gegebenen Antworten wörtlich zu protokollieren (§§ 164 Abs 4, 161 Abs 3 StPO; vgl Kirchbacher, WK-StPO § 200 aF Rz 3). Grundsätzlich zeigt die Vernehmungsrealität, dass es fast unmöglich ist, ohne Suggestivfragen auszukommen, wenn man in einer allgemein verständlichen Weise fragen will (Graßberger, Psychologie des Strafverfahrens² 146) - vor allem mit Bezug auf rechtlich relevante subjektive Momente.« Fragen, mit denen Umstände vorgehalten werden, die erst durch die Antwort festgestellt werden sollen, dürfen nur gestellt werden, wenn dies zum Verständnis des Zusammenhangs erforderlich ist, sind aber nicht verboten; solche Fragen und die Antworten sind wörtlich zu protokollieren (`vorhaltFrageZulaessig`, `vorhaltFrageWoertlichZuProtokollieren`; zu § 164 Abs 4, § 161 Abs 3).
* § 162, OGH **RS0124164** (`ECLI:AT:OGH0002:2008:RS0124164`, 13Os83/08t; 2008-08-27): »Das aus Gründen der Beweistauglichkeit geltende Verhüllungsverbot des § 162 StPO betrifft nur Zeugen, die Vorschrift des § 5 Abs 1 erster Satz StPO steht seiner Ausdehnung auf Angeklagte entgegen.« Das Verhüllungsverbot betrifft nur Zeugen, nicht Angeklagte (`verhuellungVerboten`).
Gelesen und nicht übernommen:
* RS0097533, RS0105899, RS0105900, RS0096477, RS0087522, RS0096183, RS0097538, RS0053464 und RS0053475 (zu § 160 alt: Zwangsmittel und Beugemittel gegen Zeugen, Entschlagungserklärung und Immunität; RS0098017 ist in `StPO.ZeugenAussagepflichtBefreiung.informationNachtraeglich` gerechnet): Die Beugemittel gegen Zeugen stehen heute in § 93 Abs 2 (`StPO.ZwangsgewaltBeugemittelOrdnungsstrafen`); die Rechtssätze zu den Beugemitteln gegen unmündige Zeugen, zur Ermächtigung und zu Abgeordneten sind dort nicht gerechnet (siehe Offenes im Paketbericht).
* RS0097629 (Suggestivfragen weder verboten noch ist die Missachtung der Formvorschrift mit Nichtigkeit bedroht, zu §§ 167, 200 alt) und RS0097621 (Stellung von Suggestivfragen nicht verboten, im Gegensatz zu Kaptativ- und Fangfragen, §§ 167 und 200 Abs 2 alt): Rechtssätze zur Fassung vor dem Strafprozessreformgesetz; der heutige § 161 Abs 3 Satz 1 knüpft die Zulässigkeit an die Erforderlichkeit zum Verständnis (RS0124026). Eine Nichtigkeitsfolge nennt der Text nicht (`nichtGeregelt`).
* RS0130633 (bloße Behauptungen oder Spekulationen des Verteidigers im Eröffnungsplädoyer über die Identität eines Zeugen beeinflussen den Identitätsschutz nicht; § 229 Abs 1 Z 3, § 162): betrifft das Hauptverfahren; im Modell ist die Befürchtung auf Grund bestimmter Tatsachen Eingabe (`anonymitaetGestattbar`).
* RS0097547, RS0097551 und RS0097553 (inländische Vorschrift auch bei Rechtshilfevernehmungen im Ausland; Verlesung der im Ausland aufgenommenen Protokolle; Wiederholung der Vernehmung zur Beteiligung der Parteienvertreter; §§ 162, 302, 252 alt): Rechtshilfe und Verlesung, nicht Gegenstand der heutigen §§ 160 bis 162.
* RS0108365, RS0097556 und RS0097563 (Vernehmung in Anwesenheit dritter Personen, Verletzung des § 162 Abs 3 alt nicht mit Nichtigkeit bedroht, Verlesung nach § 252 nicht von § 162 Abs 3 abhängig): frühere Fassung und Hauptverhandlung.
* RS0097876 (Vernehmung unmündiger Zeugen durch einen Sachverständigen, § 162a Abs 4 alt): gerechnet in `StPO.KontradiktorischeVernehmung` (§ 165 Abs 5 Satz 2).
* RS0075055, RS0097582, RS0075090, RS0074811, RS0075089, RS0097601, RS0097588, RS0097597 und RS0097599 (Dolmetscher und Übersetzung für den Angeklagten, § 163 alt): Rechtssätze zum Dolmetscher heißen heute § 56 und §§ 126 ff (`StPO.Uebersetzungshilfe`); § 163 heute regelt die Gegenüberstellung. Sie sind für die heutige Gegenüberstellung nicht einschlägig.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚In der Regel jeder Zeuge einzeln und in Abwesenheit‘ (§ 160 Abs 1 Satz 1):** Eine Regel ohne genannte Ausnahme; das Modell nimmt das Vorliegen eines Ausnahmegrundes als Wertung (`nein`: einzeln zu vernehmen; `ja`: nichts geregelt).
* **‚Können in ihrer Wohnung … gehört werden‘ (Satz 2):** Befugnis bei Verhinderung durch Krankheit, Gebrechlichkeit oder andere berücksichtigungswürdige Umstände; die Verhinderung ist hinreichend (Eingabe).
* **‚Auf Verlangen des Zeugen‘ und ‚jedenfalls‘ (§ 160 Abs 2 Satz 1, Abs 3):** Nach Abs 2 Satz 1 hängt die Gestattung vom Verlangen ab, nach Abs 3 ist bei psychisch Kranken, in der Entscheidungsfähigkeit Beschränkten und Kindern unter vierzehn Jahren ‚jedenfalls‘ eine Vertrauensperson beizuziehen (ohne Verlangen).
* **‚Als Vertrauensperson kann ausgeschlossen werden‘ (§ 160 Abs 2 Satz 3):** Die vier Gründe sind hinreichend; die Wertung ‚besorgen lässt‘ ist nach RS0109957 sachlich zu begründen und muss das mit Vertrauenspersonen Übliche übersteigen (Eingabe).
* **‚Danach‘, ‚sodann‘ (§ 161 Abs 1 und 2):** Jeder Schritt ist als Pflicht mit der Voraussetzung gerechnet, dass der vorhergehende erfolgt ist (`ermahnungVorBeginn`, `personalienAbzufragen`, `zusammenhaengendeDarstellungErbitten`, `unklarheitenAufklaeren`); ob Abweichungen von der Reihenfolge zulässig sind oder welche Folge sie haben, sagt der Text nicht (`nichtGeregelt`), das Modell führt keine Reihenfolgeprüfung.
* **‚Möglichst nicht öffentlich bekannt werden‘ (§ 161 Abs 1 Satz 3):** Eine Soll-Anordnung ohne genannte Rechtsfolge; das Modell rechnet die Pflicht, darauf zu achten, nicht den Erfolg.
* **‚Es sei denn … unerlässlich‘ (§ 161 Abs 3 Satz 2):** Die Ausnahme ist eine Wertung der besonderen Umstände (Eingabe); fehlt sie, ist die Frage ausgeschlossen.
* **‚Kann ihm gestattet werden‘ (§ 162 Satz 1) und ‚zu befürchten ist‘:** Die Gefahrenbefürchtung auf Grund bestimmter Tatsachen ist hinreichend (Eingabe); ob die Gestattung im Ermessen liegt, sagt der Text mit ‚kann‘ nur als Befugnis.
* **‚Mienenspiel … unerlässlich‘ (§ 162 Satz 3):** Das Verbot der Verhüllung knüpft an die Wahrnehmbarkeit des Mienenspiels, soweit für die Glaubwürdigkeit unerlässlich (Eingabe).
* **‚Gleiches gilt‘ (§ 163 Abs 2 Satz 1) und ‚im Übrigen‘ (Abs 3):** ‚Gleiches‘ erstreckt Satz 2 bis 4 des Abs 1 auf Lichtbilder und Stimmproben; ‚im Übrigen‘ bezeichnet die Konfrontation als weiteren Fall.

## Befunde

* **Einzelvernehmung und Vertrauensperson (`vernehmung_beispiele_160`, `vertrauensperson_beispiele_160`, `vertrauensperson_verschwiegenheit_wie_301`):** Einzelne Vernehmung in der Regel, Vertrauensperson auf Verlangen, Hinweis in der Ladung, Ausschluss bei vier Gründen, Verschwiegenheit nach § 301 Abs 2 StGB (Brücke), Beiziehung bei Kindern unter vierzehn.
* **Ablauf und Fragen (`ablauf_beispiele_160`, `fragen_beispiele_160`):** Ermahnung, Personalien, zusammenhängende Darstellung, Aufklärung; Vorhaltfragen nur bei Erforderlichkeit und wörtlich zu protokollieren; Fragen nach Strafverfahren und höchstpersönlichem Lebensbereich unzulässig außer bei Unerlässlichkeit.
* **Anonyme Aussage (`anonymitaet_beispiele`, `anonymitaet_wie_51_abs2`, `verhuellung_beispiele`):** Gestattung bei ernster Gefahr; Veränderung der äußeren Erscheinung; kein Verhüllen des Gesichts (nur Zeugen); Brücke zu § 51 Abs 2 Satz 1.
* **Gegenüberstellung (`gegenueberstellung_beispiele`, `konfrontation_beispiele`):** Ablauf, Gleichstellung von Lichtbildern und Stimmproben, Konfrontation bei erheblichen Abweichungen, Teilnahme des Verteidigers.

**Annahmen:** Alle Wertungen und Tatsachen sind Eingaben. Die Ladung der Zeugen (§ 153) steht in `StPO.ErkundigungenVernehmungen`, die Beugemittel in `StPO.ZwangsgewaltBeugemittelOrdnungsstrafen`.

## Mutationstest

Siehe den Bericht zum Paket (`reviews/2026-12-20-stpo-paket-06.md`). Endstand (`tools/mutiere.py`, `-j 2`, 20. Dezember 2026): 56 Mutanten, 45 gültig, 43 getötet, 2 überlebt, 11 ungültig. Die 2 Überlebenden vertauschen nur die Operanden oder die Klammerung von `Wertung.und` oder `Wertung.oder` (gleichwertig). Sätze ohne brechenden Mutanten (die geprüften Definitionen haben keinen gültigen Mutanten oder der Satz ist eine Brücke): `vernehmung_beispiele_160`, `anonymitaet_beispiele`, `verhuellung_beispiele`, `anonymitaet_wie_51_abs2`.

## Nicht modelliert

Alle Stellen sind einer Definition oder einem Satz zugeordnet (`@key`). Nicht abgebildet sind innerhalb der Stellen die Bedeutung von ‚Verfahrensbeteiligte‘ (§ 160 Abs 1 Satz 1), die ‚geeigneten bildgebenden Verfahren‘ (§ 163 Abs 1 Satz 4) und die Beschaffenheit von Lichtbildern und Stimmproben.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 160, 161, 162, 163 StPO, OGH RS0109957, RS0124026, RS0124164 | `vernehmung_beispiele_160`, `vertrauensperson_beispiele_160`, `vertrauensperson_verschwiegenheit_wie_301`, `ablauf_beispiele_160`, `fragen_beispiele_160`, `anonymitaet_beispiele`, `verhuellung_beispiele`, `anonymitaet_wie_51_abs2`, `gegenueberstellung_beispiele`, `konfrontation_beispiele`

namespace AustrianLawLean.StPO.ZeugenvernehmungDurchfuehrung

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## § 160: Durchführung der Vernehmung -/

/-- § 160 Abs 1 Satz 1: In der Regel ist jeder Zeuge einzeln und in Abwesenheit der Verfahrensbeteiligten und anderer Zeugen zu vernehmen: Ohne Ausnahmegrund besteht die Pflicht (`besteht`); mit einem Ausnahmegrund sagt der Satz nichts (`nichtGeregelt`); bei offenem Ausnahmegrund bleibt das Ergebnis `offen`.
    * @key p160/abs1/satz1 -/
def einzelneVernehmung (ausnahmegrundVorhanden : Wertung) : Ausgang :=
  match ausnahmegrundVorhanden with
  | .nein => .besteht
  | .ja => .nichtGeregelt
  | .offen => .offen

/-- § 160 Abs 1 Satz 2: Personen, die durch Krankheit oder Gebrechlichkeit oder aus anderen berücksichtigungswürdigen Umständen verhindert sind, eine Ladung zu befolgen, können in ihrer Wohnung oder an ihrem sonstigen Aufenthaltsort gehört werden (hinreichende Bedingung der Befugnis, `besteht`; sonst `nichtGeregelt`; offen bleibt `offen`).
    * @key p160/abs1/satz2 -/
def vernehmungAmAufenthaltsort (verhindertDurchKrankheitGebrechlichkeitOderBeruecksichtigungswuerdigeUmstaende : Wertung) : Ausgang :=
  vonWertungHinreichend verhindertDurchKrankheitGebrechlichkeitOderBeruecksichtigungswuerdigeUmstaende

/-- § 160 Abs 2 Satz 1: Auf Verlangen des Zeugen ist einer Person seines Vertrauens die Anwesenheit bei der Vernehmung zu gestatten (`besteht`, wenn der Zeuge es verlangt und kein Ausschlussgrund nach Satz 3 vorliegt). Liegt ein Ausschlussgrund nach Satz 3 vor (der Ausschlussgrund ergibt `besteht`), kann die Person ausgeschlossen werden: Die Pflicht zur Gestattung besteht dann nicht ohne Weiteres (`nichtGeregelt`); ist der Ausschlussgrund offen, bleibt es `offen`. Verlangt der Zeuge es nicht, sagt der Satz nichts (`nichtGeregelt`). Der Ausschlussgrund kommt aus `ausschlussDerVertrauensperson`.
    * @key p160/abs2/satz1 -/
def vertrauenspersonGestatten (zeugeVerlangtEs : Bool) (ausschlussNachSatz3 : Ausgang) : Ausgang :=
  if zeugeVerlangtEs then
    (match ausschlussNachSatz3 with
     | .besteht => .nichtGeregelt
     | .offen => .offen
     | _ => .besteht)
  else .nichtGeregelt

/-- § 160 Abs 2 Satz 2: Auf dieses Recht ist in der Ladung hinzuweisen (`besteht` für die Ladung eines Zeugen); sonst `nichtGeregelt`.
    * @key p160/abs2/satz2 -/
def hinweisInDerLadung (ladungEinesZeugen : Bool) : Ausgang :=
  if ladungEinesZeugen then .besteht else .nichtGeregelt

/-- § 160 Abs 2 Satz 3: Als Vertrauensperson kann ausgeschlossen werden, wer der Mitwirkung an der Straftat verdächtig ist, wer als Zeuge vernommen wurde oder werden soll und wer sonst am Verfahren beteiligt ist oder besorgen lässt, dass seine Anwesenheit den Zeugen an einer freien und vollständigen Aussage beeinflussen könnte: hinreichende Bedingungen der Befugnis (`besteht`; sonst `nichtGeregelt`; offen bleibt `offen`). Die Sorge muss sachlich begründet sein und das mit der Anwesenheit von Vertrauenspersonen in der Regel Verbundene übersteigen (RS0109957): `besorgnisSachlichBegruendetUndUeberUeblichesMass`.
    * @key p160/abs2/satz3 -/
def ausschlussDerVertrauensperson (mitwirkungAnDerStraftatVerdaechtig alsZeugeVernommenOderVorgesehen sonstAmVerfahrenBeteiligt besorgnisSachlichBegruendetUndUeberUeblichesMass : Wertung) : Ausgang :=
  vonWertungHinreichend (Wertung.oder mitwirkungAnDerStraftatVerdaechtig (Wertung.oder alsZeugeVernommenOderVorgesehen (Wertung.oder sonstAmVerfahrenBeteiligt besorgnisSachlichBegruendetUndUeberUeblichesMass)))

/-- § 160 Abs 2 Satz 4: Vertrauenspersonen sind zur Verschwiegenheit über ihre Wahrnehmungen im Zuge der Vernehmung verpflichtet (§ 301 Abs 2 StGB; `besteht` für eine Vertrauensperson); sonst `nichtGeregelt`.
    * @key p160/abs2/satz4 -/
def verschwiegenheitDerVertrauensperson (istVertrauensperson : Bool) : Ausgang :=
  if istVertrauensperson then .besteht else .nichtGeregelt

/-- § 160 Abs 3: Der Vernehmung einer Person, die psychisch krank oder vergleichbar in ihrer Entscheidungsfähigkeit beschränkt ist oder die das vierzehnte Lebensjahr noch nicht zurückgelegt hat, ist jedenfalls eine Person ihres Vertrauens beizuziehen (`besteht`; auch ohne Verlangen); sonst `nichtGeregelt`; ist die Beschränkung offen und das Alter mindestens 14, bleibt das Ergebnis `offen`.
    * @key p160/abs3 -/
def vertrauenspersonBeizuziehen (psychischKrankOderInDerEntscheidungsfaehigkeitBeschraenkt : Wertung) (alterJahre : Nat) : Ausgang :=
  vonWertungHinreichend (Wertung.oder psychischKrankOderInDerEntscheidungsfaehigkeitBeschraenkt (Wertung.ofBool (decide (alterJahre < 14))))

/-! ## § 161: Ablauf der Vernehmung -/

/-- § 161 Abs 1 Satz 1: Der Zeuge ist vor Beginn der Vernehmung zu ermahnen, richtig und vollständig auszusagen (`besteht`, wenn eine Zeugenvernehmung beginnt); sonst `nichtGeregelt`.
    * @key p161/abs1/satz1 -/
def ermahnungVorBeginn (zeugenvernehmungBeginnt : Bool) : Ausgang :=
  if zeugenvernehmungBeginnt then .besteht else .nichtGeregelt

/-- § 161 Abs 2 Satz 1: „Danach“, also nach der Befragung über Personalien und Verhältnis zum Beschuldigten (Abs 1 Satz 2), ist der Zeuge um eine zusammenhängende Darstellung seiner Wahrnehmungen zu ersuchen (`besteht`, wenn die Befragung nach Abs 1 Satz 2 erfolgt ist); sonst `nichtGeregelt` (der Text nennt für eine abweichende Reihenfolge keine Rechtsfolge).
    * @key p161/abs2/satz1 -/
def zusammenhaengendeDarstellungErbitten (befragungNachAbs1Satz2Erfolgt : Bool) : Ausgang :=
  if befragungNachAbs1Satz2Erfolgt then .besteht else .nichtGeregelt

/-- § 161 Abs 2 Satz 2: „Sodann“, also nach der zusammenhängenden Darstellung, sind allfällige Unklarheiten oder Widersprüche aufzuklären (`besteht`, wenn die Darstellung erfolgt ist und Unklarheiten oder Widersprüche bestehen); sonst `nichtGeregelt`; bleibt offen, ob welche bestehen, ist das Ergebnis `offen`.
    * @key p161/abs2/satz2 -/
def unklarheitenAufklaeren (darstellungErfolgt : Bool) (unklarheitenOderWidersprueche : Wertung) : Ausgang :=
  if darstellungErfolgt then vonWertungHinreichend unklarheitenOderWidersprueche else .nichtGeregelt

/-- Die Personalien, nach denen der Zeuge zu befragen ist (§ 161 Abs 1 Satz 2). -/
inductive Personaldatum where
  | vornameUndFamilienname
  | geburtsort
  | geburtsdatum
  | beruf
  | wohnortOderLadungsanschrift
  | verhaeltnisZumBeschuldigten
  | anderes
  deriving DecidableEq, Repr

/-- § 161 Abs 1 Satz 2: Der Zeuge ist über Vor- und Familienname, Geburtsort und -datum, Beruf und Wohnort oder eine sonstige zur Ladung geeignete Anschrift sowie über sein Verhältnis zum Beschuldigten zu befragen (`besteht`); über anderes sagt der Satz nichts (`nichtGeregelt`; Fragen nach anderem Persönlichen regelt Abs 3 Satz 2).
    * @key p161/abs1/satz2 -/
def personalienAbzufragen : Personaldatum → Ausgang
  | .anderes => .nichtGeregelt
  | _ => .besteht

/-- § 161 Abs 1 Satz 3: Im Falle der Anwesenheit anderer Personen ist darauf zu achten, dass die persönlichen Verhältnisse des Zeugen möglichst nicht öffentlich bekannt werden (die Pflicht, darauf zu achten, `besteht`, wenn andere Personen anwesend sind; sonst `nichtGeregelt`).
    * @key p161/abs1/satz3 -/
def schutzDerPersoenlichenVerhaeltnisse (andereAnwesend : Bool) : Ausgang :=
  if andereAnwesend then .besteht else .nichtGeregelt

/-- § 161 Abs 3 Satz 1 (erster Teil): Fragen, mit denen dem Zeugen Umstände vorgehalten werden, die erst durch seine Antwort festgestellt werden sollen, dürfen „nur dann“ gestellt werden, wenn dies zum Verständnis des Zusammenhanges erforderlich ist: Ist es nicht erforderlich, ist die Frage ausgeschlossen; ist es erforderlich, sagt der Satz nichts darüber, ob sie auch sonst zulässig ist (`nichtGeregelt`; nicht verboten, RS0124026); offen bleibt `offen`.
    * @key p161/abs3/satz1 -/
def vorhaltFrageZulaessig (erforderlichZumVerstaendnisDesZusammenhangs : Wertung) : Ausgang :=
  vonWertungNotwendig erforderlichZumVerstaendnisDesZusammenhangs

/-- § 161 Abs 3 Satz 1 (zweiter Teil): Solche Fragen und die darauf gegebenen Antworten sind wörtlich zu protokollieren (`besteht`, wenn eine solche Frage gestellt wurde); sonst `nichtGeregelt`. Eine Nichtigkeitsfolge nennt der Text nicht.
    * @key p161/abs3/satz1 -/
def vorhaltFrageWoertlichZuProtokollieren (vorhaltFrageGestellt : Bool) : Ausgang :=
  if vorhaltFrageGestellt then .besteht else .nichtGeregelt

/-- Die Art der Frage in § 161 Abs 3 Satz 2: nach früheren oder anhängigen strafgerichtlichen Verfahren gegen den Zeugen und deren Ausgang, nach dem höchstpersönlichen Lebensbereich oder andere Fragen. -/
inductive Fragenart where
  | strafverfahrenGegenDenZeugenUndAusgang
  | hoechstpersoenlicherLebensbereich
  | andere
  deriving DecidableEq, Repr

/-- § 161 Abs 3 Satz 2: Fragen nach allfälligen strafgerichtlichen Verfahren gegen den Zeugen und deren Ausgang sowie nach Umständen aus dem höchstpersönlichen Lebensbereich des Zeugen dürfen nicht gestellt werden (`ausgeschlossen`), es sei denn, dass dies nach den besonderen Umständen des Falles unerlässlich ist (dann `nichtGeregelt`; offen bleibt `offen`). Für andere Fragen sagt der Satz nichts (`nichtGeregelt`).
    * @key p161/abs3/satz2 -/
def frageUnzulaessig (a : Fragenart) (unerlaesslichNachDenBesonderenUmstaenden : Wertung) : Ausgang :=
  match a with
  | .andere => .nichtGeregelt
  | _ => match unerlaesslichNachDenBesonderenUmstaenden with | .nein => .ausgeschlossen | .ja => .nichtGeregelt | .offen => .offen

/-! ## § 162: Anonyme Aussage -/

/-- § 162 Satz 1: Ist auf Grund bestimmter Tatsachen zu befürchten, dass der Zeuge sich oder einen Dritten durch die Bekanntgabe des Namens und anderer Angaben zur Person oder durch Beantwortung von Fragen, die Rückschlüsse darauf zulassen, einer ernsten Gefahr für Leben, Gesundheit, körperliche Unversehrtheit oder Freiheit aussetzen würde, kann ihm gestattet werden, solche Fragen nicht zu beantworten (hinreichende Bedingung der Befugnis, `besteht`; sonst `nichtGeregelt`; offen bleibt `offen`). Die ‚in § 162 angeführte Gefahr‘ des § 51 Abs 2 Satz 1 ist diese Gefahr (Brücke `anonymitaet_wie_51_abs2`).
    * @key p162/t1/satz1 -/
def anonymitaetGestattbar (ernsteGefahrAufGrundBestimmterTatsachenZuBefuerchten : Wertung) : Ausgang :=
  vonWertungHinreichend ernsteGefahrAufGrundBestimmterTatsachenZuBefuerchten

/-- § 162 Satz 2: In diesem Fall (Gestattung nach Satz 1) ist auch zulässig, dass der Zeuge seine äußere Erscheinung derart verändert, dass er nicht wieder erkannt werden kann (`besteht` im Fall der Gestattung; sonst `nichtGeregelt`; offene Gestattung bleibt `offen`).
    * @key p162/t1/satz2 -/
def aenderungDerAeusserenErscheinung (gestattungNachSatz1 : Ausgang) : Ausgang :=
  match gestattungNachSatz1 with
  | .besteht => .besteht
  | .offen => .offen
  | _ => .nichtGeregelt

/-- Die Rolle der Person, deren Gesicht verhüllt sein soll: Zeuge oder Angeklagter. -/
inductive Rolle where
  | zeuge
  | angeklagter
  deriving DecidableEq, Repr

/-- § 162 Satz 3: Es ist dem Zeugen nicht gestattet, sein Gesicht derart zu verhüllen, dass sein Mienenspiel nicht soweit wahrgenommen werden kann, als dies für die Beurteilung der Glaubwürdigkeit seiner Aussage unerlässlich ist: Das Verbot besteht (`ausgeschlossen`, die Verhüllung), wenn das Mienenspiel nicht genügend wahrnehmbar ist; ist es genügend wahrnehmbar, sagt der Satz nichts (`nichtGeregelt`; offen bleibt `offen`). Das Verbot betrifft nur Zeugen, nicht Angeklagte (RS0124164: § 5 Abs 1 Satz 1 steht der Ausdehnung entgegen): Für sie `nichtGeregelt`.
    * @key p162/t1/satz3 -/
def verhuellungVerboten (r : Rolle) (mienenspielGenuegendWahrnehmbar : Wertung) : Ausgang :=
  match r with
  | .angeklagter => .nichtGeregelt
  | .zeuge => match mienenspielGenuegendWahrnehmbar with | .nein => .ausgeschlossen | .ja => .nichtGeregelt | .offen => .offen

/-! ## § 163: Gegenüberstellung -/

/-- § 163 Abs 1 Satz 1: Einem Zeugen können mehrere Personen – offen oder verdeckt – gegenübergestellt werden, unter denen sich eine befindet, die verdächtig ist (hinreichende Bedingung der Befugnis, `besteht`; sonst `nichtGeregelt`).
    * @key p163/abs1/satz1 -/
def gegenuebergestelltWerdenKoennen (mehrerePersonen darunterEineVerdaechtige : Bool) : Ausgang :=
  if mehrerePersonen && darunterEineVerdaechtige then .besteht else .nichtGeregelt

/-- § 163 Abs 1 Satz 2 (erster Teil): Zuvor, also vor der Gegenüberstellung, ist der Zeuge aufzufordern, zur Unterscheidung erforderliche Kennzeichen des Verdächtigen zu beschreiben (`besteht`, wenn eine Gegenüberstellung bevorsteht); sonst `nichtGeregelt`.
    * @key p163/abs1/satz2 -/
def beschreibungVorherAufzufordern (gegenueberstellungBevorsteht : Bool) : Ausgang :=
  if gegenueberstellungBevorsteht then .besteht else .nichtGeregelt

/-- § 163 Abs 1 Satz 3: Sodann, also nach der Gegenüberstellung, ist der Zeuge zur Angabe aufzufordern, ob er eine Person erkenne und auf Grund welcher Umstände dies der Fall sei (`besteht`, wenn die Gegenüberstellung stattgefunden hat); sonst `nichtGeregelt`.
    * @key p163/abs1/satz3 -/
def erkennenAngabeAufzufordern (gegenueberstellungDurchgefuehrt : Bool) : Ausgang :=
  if gegenueberstellungDurchgefuehrt then .besteht else .nichtGeregelt

/-- § 163 Abs 1 Satz 4 (erster Teil): Dieser Vorgang ist zu protokollieren (`besteht`, wenn die Gegenüberstellung durchgeführt wird); sonst `nichtGeregelt`.
    * @key p163/abs1/satz4 -/
def vorgangZuProtokollieren (gegenueberstellungDurchgefuehrt : Bool) : Ausgang :=
  if gegenueberstellungDurchgefuehrt then .besteht else .nichtGeregelt

/-- § 163 Abs 1 Satz 2 (zweiter Teil): Die gegenübergestellten Personen haben der Beschreibung möglichst ähnlich zu sein: Das Maß der Ähnlichkeit ist Eingabe; die Pflicht `besteht`, sobald eine Beschreibung vorliegt; sonst `nichtGeregelt`.
    * @key p163/abs1/satz2 -/
def aehnlichkeitMitDerBeschreibung (beschreibungVorliegt : Bool) : Ausgang :=
  if beschreibungVorliegt then .besteht else .nichtGeregelt

/-- § 163 Abs 1 Satz 4 (zweiter Teil): Der Vorgang kann durch geeignete bildgebende Verfahren unterstützt werden (`besteht` als Befugnis, wenn die Gegenüberstellung durchgeführt wird); sonst `nichtGeregelt`.
    * @key p163/abs1/satz4 -/
def bildgebendeVerfahrenZulaessig (gegenueberstellungDurchgefuehrt : Bool) : Ausgang :=
  if gegenueberstellungDurchgefuehrt then .besteht else .nichtGeregelt

/-- Das Mittel des Wiedererkennens (§ 163 Abs 2 Satz 1): Gegenüberstellung, Einsicht in Lichtbilder, Anhörung von Stimmproben oder anderes. -/
inductive Wiedererkennungsmittel where
  | gegenueberstellung
  | lichtbilder
  | stimmproben
  | anderes
  deriving DecidableEq, Repr

/-- § 163 Abs 2 Satz 1: Gleiches (Abs 1 Satz 2 bis 4) gilt bei der Einsicht in Lichtbilder und der Anhörung von Stimmproben (`besteht` für diese Mittel; auch für die Gegenüberstellung selbst nach Abs 1); für anderes sagt der Satz nichts (`nichtGeregelt`).
    * @key p163/abs2/satz1 -/
def ablaufNachAbs1 : Wiedererkennungsmittel → Ausgang
  | .gegenueberstellung | .lichtbilder | .stimmproben => .besteht
  | .anderes => .nichtGeregelt

/-- § 163 Abs 2 Satz 2: Soll der Zeuge Gegenstände wieder erkennen, die als Beweismittel von Bedeutung sind, ist er zunächst aufzufordern, diesen Gegenstand und gegebenenfalls seine Unterscheidungsmerkmale zu beschreiben (`besteht`, wenn ein Gegenstand wiedererkannt werden soll); sonst `nichtGeregelt`.
    * @key p163/abs2/satz2 -/
def gegenstandZuerstBeschreiben (gegenstandSollWiedererkanntWerden : Bool) : Ausgang :=
  if gegenstandSollWiedererkanntWerden then .besteht else .nichtGeregelt

/-- § 163 Abs 3 Satz 1: Im Übrigen ist eine Konfrontation des Beschuldigten oder eines Zeugen mit anderen Zeugen oder Beschuldigten zulässig, wenn die jeweiligen Aussagen in erheblichen Umständen voneinander abweichen und anzunehmen ist, dass die Aufklärung der Widersprüche dadurch gefördert werden kann (hinreichende Bedingung, `besteht`; sonst `nichtGeregelt`; offen bleibt `offen`).
    * @key p163/abs3/satz1 -/
def konfrontationZulaessig (aussagenWeichenInErheblichenUmstaendenAb aufklaerungDurchKonfrontationAnzunehmen : Wertung) : Ausgang :=
  vonWertungHinreichend (Wertung.und aussagenWeichenInErheblichenUmstaendenAb aufklaerungDurchKonfrontationAnzunehmen)

/-- § 163 Abs 3 Satz 2: Die einander gegenübergestellten Personen sind über jeden einzelnen Umstand ihrer voneinander abweichenden oder einander widersprechenden Aussagen besonders zu vernehmen; die beiderseitigen Antworten sind zu protokollieren (`besteht`, wenn konfrontiert wird); sonst `nichtGeregelt`.
    * @key p163/abs3/satz2 -/
def konfrontationBesondersZuVernehmen (konfrontationDurchgefuehrt : Bool) : Ausgang :=
  if konfrontationDurchgefuehrt then .besteht else .nichtGeregelt

/-- § 163 Abs 4: Sofern der Beschuldigte zur Gegenüberstellung beigezogen wird, ist auch seinem Verteidiger Gelegenheit zur Teilnahme zu geben (`besteht`); sonst `nichtGeregelt`.
    * @key p163/abs4 -/
def teilnahmeDesVerteidigers (beschuldigterBeigezogen : Bool) : Ausgang :=
  if beschuldigterBeigezogen then .besteht else .nichtGeregelt

/-! ## Sätze -/

/-- Beispiele zu § 160 Abs 1: Einzelne Vernehmung in der Regel; Befugnis bei Verhinderung. -/
theorem vernehmung_beispiele_160 :
    einzelneVernehmung .nein = .besteht ∧ einzelneVernehmung .ja = .nichtGeregelt ∧ einzelneVernehmung .offen = .offen ∧
    vernehmungAmAufenthaltsort .ja = .besteht ∧ vernehmungAmAufenthaltsort .nein = .nichtGeregelt ∧ vernehmungAmAufenthaltsort .offen = .offen := by
  decide

/-- Beispiele zu § 160 Abs 2 und 3: Vertrauensperson auf Verlangen, Hinweis in der Ladung, Ausschluss bei jedem der vier Gründe (RS0109957: die Sorge muss sachlich begründet sein), Verschwiegenheit, Beiziehung bei Beschränkung und Kindern unter vierzehn. -/
theorem vertrauensperson_beispiele_160 :
    vertrauenspersonGestatten true .nichtGeregelt = .besteht ∧ vertrauenspersonGestatten false .nichtGeregelt = .nichtGeregelt ∧
    vertrauenspersonGestatten true (ausschlussDerVertrauensperson .ja .nein .nein .nein) = .nichtGeregelt ∧
    vertrauenspersonGestatten true (ausschlussDerVertrauensperson .nein .nein .nein .offen) = .offen ∧
    vertrauenspersonGestatten true (ausschlussDerVertrauensperson .nein .nein .nein .nein) = .besteht ∧
    vertrauenspersonGestatten false .besteht = .nichtGeregelt ∧
    hinweisInDerLadung true = .besteht ∧ hinweisInDerLadung false = .nichtGeregelt ∧
    ausschlussDerVertrauensperson .ja .nein .nein .nein = .besteht ∧ ausschlussDerVertrauensperson .nein .ja .nein .nein = .besteht ∧
    ausschlussDerVertrauensperson .nein .nein .ja .nein = .besteht ∧ ausschlussDerVertrauensperson .nein .nein .nein .ja = .besteht ∧
    ausschlussDerVertrauensperson .nein .nein .nein .nein = .nichtGeregelt ∧ ausschlussDerVertrauensperson .nein .nein .nein .offen = .offen ∧
    verschwiegenheitDerVertrauensperson true = .besteht ∧ verschwiegenheitDerVertrauensperson false = .nichtGeregelt ∧
    vertrauenspersonBeizuziehen .ja 40 = .besteht ∧ vertrauenspersonBeizuziehen .nein 13 = .besteht ∧ vertrauenspersonBeizuziehen .nein 14 = .nichtGeregelt ∧
    vertrauenspersonBeizuziehen .nein 40 = .nichtGeregelt ∧ vertrauenspersonBeizuziehen .offen 40 = .offen ∧ vertrauenspersonBeizuziehen .offen 10 = .besteht := by
  decide

/-- Brücke zu § 301 Abs 2 StGB (`StGB.Beguenstigung.beurteile301`): Verletzt eine Vertrauensperson die ihr auferlegte Pflicht zur Geheimhaltung (§ 160 Abs 2 Satz 4), ist das nach § 301 Abs 2 StGB mit Freiheitsstrafe bis zu sechs Monaten oder Geldstrafe bis zu 360 Tagessätzen bedroht (Rahmen). -/
theorem vertrauensperson_verschwiegenheit_wie_301 :
    verschwiegenheitDerVertrauensperson true = .besteht ∧
    AustrianLawLean.StGB.Beguenstigung.rahmen301 .geheimhaltung = ⟨0, 6, some 360⟩ := by
  decide

/-- Beispiele zu § 161 Abs 1 und 2: Ermahnung vor Beginn, Personalien, darauf folgende Schritte (zusammenhängende Darstellung, Aufklärung von Unklarheiten). -/
theorem ablauf_beispiele_160 :
    ermahnungVorBeginn true = .besteht ∧ ermahnungVorBeginn false = .nichtGeregelt ∧
    zusammenhaengendeDarstellungErbitten true = .besteht ∧ zusammenhaengendeDarstellungErbitten false = .nichtGeregelt ∧
    unklarheitenAufklaeren true .ja = .besteht ∧ unklarheitenAufklaeren true .nein = .nichtGeregelt ∧ unklarheitenAufklaeren true .offen = .offen ∧
    unklarheitenAufklaeren false .ja = .nichtGeregelt ∧
    personalienAbzufragen .vornameUndFamilienname = .besteht ∧ personalienAbzufragen .geburtsort = .besteht ∧ personalienAbzufragen .geburtsdatum = .besteht ∧
    personalienAbzufragen .beruf = .besteht ∧ personalienAbzufragen .wohnortOderLadungsanschrift = .besteht ∧ personalienAbzufragen .verhaeltnisZumBeschuldigten = .besteht ∧
    personalienAbzufragen .anderes = .nichtGeregelt ∧ schutzDerPersoenlichenVerhaeltnisse true = .besteht ∧ schutzDerPersoenlichenVerhaeltnisse false = .nichtGeregelt := by
  decide

/-- Beispiele zu § 161 Abs 3: Vorhaltfragen nur bei Erforderlichkeit (RS0124026), wörtlich zu protokollieren; Fragen nach Strafverfahren und höchstpersönlichem Lebensbereich außer bei Unerlässlichkeit. -/
theorem fragen_beispiele_160 :
    vorhaltFrageZulaessig .nein = .ausgeschlossen ∧ vorhaltFrageZulaessig .ja = .nichtGeregelt ∧ vorhaltFrageZulaessig .offen = .offen ∧
    vorhaltFrageWoertlichZuProtokollieren true = .besteht ∧ vorhaltFrageWoertlichZuProtokollieren false = .nichtGeregelt ∧
    frageUnzulaessig .strafverfahrenGegenDenZeugenUndAusgang .nein = .ausgeschlossen ∧ frageUnzulaessig .hoechstpersoenlicherLebensbereich .nein = .ausgeschlossen ∧
    frageUnzulaessig .hoechstpersoenlicherLebensbereich .ja = .nichtGeregelt ∧ frageUnzulaessig .strafverfahrenGegenDenZeugenUndAusgang .offen = .offen ∧
    frageUnzulaessig .andere .nein = .nichtGeregelt := by
  decide

/-- Beispiele zu § 162: Gestattung bei ernster Gefahr, Veränderung der äußeren Erscheinung, Verhüllungsverbot nur für Zeugen (RS0124164). -/
theorem anonymitaet_beispiele :
    anonymitaetGestattbar .ja = .besteht ∧ anonymitaetGestattbar .nein = .nichtGeregelt ∧ anonymitaetGestattbar .offen = .offen ∧
    aenderungDerAeusserenErscheinung (anonymitaetGestattbar .ja) = .besteht ∧ aenderungDerAeusserenErscheinung (anonymitaetGestattbar .nein) = .nichtGeregelt ∧
    aenderungDerAeusserenErscheinung (anonymitaetGestattbar .offen) = .offen := by
  decide

theorem verhuellung_beispiele :
    verhuellungVerboten .zeuge .nein = .ausgeschlossen ∧ verhuellungVerboten .zeuge .ja = .nichtGeregelt ∧ verhuellungVerboten .zeuge .offen = .offen ∧
    verhuellungVerboten .angeklagter .nein = .nichtGeregelt := by
  decide

/-- Brücke zu § 51 Abs 2 Satz 1 (`Akteneinsicht.ausnahmeBeiGefahr`): Besteht die in § 162 angeführte Gefahr (ernste Gefahr für Leben, Gesundheit, körperliche Unversehrtheit oder Freiheit auf Grund bestimmter Tatsachen), ist es zulässig, personenbezogene Daten von der Akteneinsicht auszunehmen, und dem Zeugen kann die Beantwortung von Fragen zur Person gestattet werden: beide Ergebnisse folgen derselben Gefahr. -/
theorem anonymitaet_wie_51_abs2 :
    anonymitaetGestattbar .ja = .besteht ∧ AustrianLawLean.StPO.Akteneinsicht.ausnahmeBeiGefahr true = .besteht ∧
    anonymitaetGestattbar .nein = .nichtGeregelt ∧ AustrianLawLean.StPO.Akteneinsicht.ausnahmeBeiGefahr false = .nichtGeregelt := by
  decide

/-- Beispiele zu § 163 Abs 1 und 2: Befugnis, Aufforderungen vor und nach der Gegenüberstellung, Protokollierung, Ähnlichkeit, bildgebende Verfahren, Gleichstellung von Lichtbildern und Stimmproben, Beschreibung des Gegenstands. -/
theorem gegenueberstellung_beispiele :
    gegenuebergestelltWerdenKoennen true true = .besteht ∧ gegenuebergestelltWerdenKoennen true false = .nichtGeregelt ∧ gegenuebergestelltWerdenKoennen false true = .nichtGeregelt ∧
    beschreibungVorherAufzufordern true = .besteht ∧ beschreibungVorherAufzufordern false = .nichtGeregelt ∧
    erkennenAngabeAufzufordern true = .besteht ∧ erkennenAngabeAufzufordern false = .nichtGeregelt ∧
    vorgangZuProtokollieren true = .besteht ∧ vorgangZuProtokollieren false = .nichtGeregelt ∧
    aehnlichkeitMitDerBeschreibung true = .besteht ∧ aehnlichkeitMitDerBeschreibung false = .nichtGeregelt ∧
    bildgebendeVerfahrenZulaessig true = .besteht ∧ bildgebendeVerfahrenZulaessig false = .nichtGeregelt ∧
    ablaufNachAbs1 .gegenueberstellung = .besteht ∧ ablaufNachAbs1 .lichtbilder = .besteht ∧ ablaufNachAbs1 .stimmproben = .besteht ∧ ablaufNachAbs1 .anderes = .nichtGeregelt ∧
    gegenstandZuerstBeschreiben true = .besteht ∧ gegenstandZuerstBeschreiben false = .nichtGeregelt := by
  decide

/-- Beispiele zu § 163 Abs 3 und 4: Konfrontation bei erheblichen Abweichungen und Förderung der Aufklärung, besondere Vernehmung, Teilnahme des Verteidigers. -/
theorem konfrontation_beispiele :
    konfrontationZulaessig .ja .ja = .besteht ∧ konfrontationZulaessig .ja .nein = .nichtGeregelt ∧ konfrontationZulaessig .nein .ja = .nichtGeregelt ∧
    konfrontationZulaessig .ja .offen = .offen ∧ konfrontationZulaessig .nein .offen = .nichtGeregelt ∧
    konfrontationBesondersZuVernehmen true = .besteht ∧ konfrontationBesondersZuVernehmen false = .nichtGeregelt ∧
    teilnahmeDesVerteidigers true = .besteht ∧ teilnahmeDesVerteidigers false = .nichtGeregelt := by
  decide

end AustrianLawLean.StPO.ZeugenvernehmungDurchfuehrung
