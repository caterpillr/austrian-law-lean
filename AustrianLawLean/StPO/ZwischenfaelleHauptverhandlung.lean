import AustrianLawLean.StPO.Beendigung
import AustrianLawLean.StPO.UnzustaendigkeitAusdehnung
import AustrianLawLean.StPO.AntragEinstellung
import AustrianLawLean.StPO.SachlicheZustaendigkeit
import AustrianLawLean.StPO.Verfahrensstellen

/-!
# Zwischenfälle in der Hauptverhandlung (§§ 277, 278, 279 StPO)

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 277 (`NOR40093267`), § 278 (`NOR40093268`), § 279 (`NOR12030590`).

Das Modul rechnet, **was der Vorsitzende tun kann, wenn ein Zeuge mit Wahrscheinlichkeit wissentlich falsch ausgesagt hat** (§ 277: Protokoll, Unterfertigung nach Vorlesung und Genehmigung, Festnahme und Vorführung; die Rechtsprechung zum Bezirksgericht, zum Ermessen und zur Beschwerde), **wann eine im Sitzungssaal verübte strafbare Handlung sofort abgeurteilt werden kann** (§ 278 Abs 1: Betreten auf frischer Tat, Antrag, Vernehmung; nicht für den Angeklagten), **wann der Täter stattdessen dem Einzelrichter vorzuführen ist** (§ 278 Abs 2), **ob Rechtsmittel dagegen aufschiebende Wirkung haben** (§ 278 Abs 1 Satz 2, mit der Brücke zu `Beendigung.aufschiebend`), **das besondere Protokoll** (§ 278 Abs 3) und **die volle Anwendung des § 263 auf die Tat des Angeklagten** (§ 279, mit der Brücke zu `UnzustaendigkeitAusdehnung.ausdehnungMoeglich`).

Zitate:
* **§ 277 StPO:**
  * § 277: „Ergibt sich aus der Hauptverhandlung mit Wahrscheinlichkeit, daß ein Zeuge wissentlich falsch ausgesagt habe, so kann der Vorsitzende über dessen Aussage ein Protokoll aufnehmen und nach geschehener Vorlesung und Genehmigung vom Zeugen unterfertigen lassen; er kann den Zeugen auch festnehmen und dem Einzelrichter des Landesgerichts vorführen lassen.“
* **§ 278 StPO:**
  * § 278 Abs 1 Satz 1: „Wird während der Hauptverhandlung im Sitzungssaal eine strafbare Handlung verübt und dabei der Täter auf frischer Tat betreten, so kann darüber mit Unterbrechung der Hauptverhandlung oder an deren Schluß auf Antrag des dazu berechtigten Anklägers sowie nach Vernehmung des Beschuldigten und der vorhandenen Zeugen vom versammelten Gerichte sogleich abgeurteilt werden.“
  * § 278 Abs 1 Satz 2: „Rechtsmittel gegen ein solches Urteil haben keine aufschiebende Wirkung.“
  * § 278 Abs 2: „Ist zur Aburteilung ein Gericht höherer Ordnung zuständig oder die sofortige Aburteilung nicht tunlich, so läßt der Vorsitzende den Täter dem Einzelrichter des Landesgerichts vorführen.“
  * § 278 Abs 3: „Über einen solchen Vorgang ist ein besonderes Protokoll aufzunehmen.“
* **§ 279 StPO:**
  * § 279: „Hat der Angeklagte während der Hauptverhandlung eine strafbare Handlung begangen, so sind die Bestimmungen des § 263 voll anzuwenden.“


Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 20. Dezember 2026, Justiz, mit Text, erste 10 Treffer je Paragraph (§ 277: 10 Treffer, § 278: 4 Treffer, § 279: 5 Treffer; alle gelesen). Nicht abgefragt: VwGH und VfGH.
* **OGH RS0096356** (`ECLI:AT:OGH0002:1977:RS0096356`): »Ergibt sich in der Hauptverhandlung mit Wahrscheinlichkeit, daß ein Zeuge wissentlich falsch ausgesagt hat, so kann das Bezirksgericht die Vorschrift des § 277 StPO anwenden, darf jedoch weder ein Unzuständigkeitsurteil fällen noch die Strafsache gemäß § 9 Abs 1 Z 1 StPO abtreten.« Rechtssatz zu früherer Fassung (nennt „§ 9 Abs 1 Z 1“ StPO aF, 1977/1986). Gerechnet in `bezirksgerichtReaktion` (das Bezirksgericht kann § 277 anwenden: `besteht`; Unzuständigkeitsurteil und Abtretung sind bei dieser Lage ausgeschlossen, solange die Wahrscheinlichkeit besteht).
* **OGH RS0099086** (`ECLI:AT:OGH0002:1980:RS0099086`): »Die Aufnahme eines abgesonderten Protokolls mit einem Zeugen wegen Verdachts der wissentlich falschen Aussage liegt im Ermessen des Vorsitzenden; die Abweisung eines darauf abzielenden Antrages stellt daher keine Nichtigkeit dar.« Gerechnet in `abweisungDesProtokollantragsNichtigkeit` (die Abweisung ist keine Nichtigkeit: `ausgeschlossen`).
* **OGH RS0099076** (`ECLI:AT:OGH0002:1951:RS0099076`): »Kein Beschwerderecht der antragstellenden Partei gegen die Entscheidung des Vorsitzenden gemäß § 277 StPO.« Gerechnet in `beschwerdeDerAntragstellendenPartei` (kein Beschwerderecht: `ausgeschlossen`).
* **OGH RS0098879** (`ECLI:AT:OGH0002:1953:RS0098879`): »§ 278 StPO gilt nicht für den Angeklagten.« Rechtssatz zu früherer Fassung (1953, vor dem Strafprozessreformgesetz). Gerechnet in `sofortigeAburteilung` und `vorfuehrungAnDenEinzelrichter` (für den Angeklagten ist § 278 nicht anwendbar; der Täter ist dann ein anderer).
* **OGH RS0098861** (`ECLI:AT:OGH0002:1953:RS0098861`): »1) Die Schöpfung getrennter Urteile in der Hauptverhandlung ist nur möglich, wenn eine nicht angeklagte Person während dieser eine Straftat begeht. 2) Macht sich der Angeklagte einer solchen schuldig, so hat es bei der Bestimmung des § 263 StPO sein Bewenden. 3) Die Anwendung des § 265 StPO setzt die Rechtskraft des Ersturteiles voraus.« Teil 1 (getrennte Urteile nur bei einer nicht angeklagten Person) gerechnet in `sofortigeAburteilung` (der Angeklagte als Täter: `ausgeschlossen`) und Teil 2 in `paragraph263Anwendbar` (§ 279 mit § 263); Teil 3 (Rechtskraft des Ersturteils als Voraussetzung des § 265) nicht übernommen: der Rechtssatz stammt von 1953 und nennt § 265 in der damaligen Fassung, ob § 265 heute denselben Inhalt hat, wurde nicht geprüft.
* **OGH RS0098859** (`ECLI:AT:OGH0002:1954:RS0098859`): »Die Vorschriften der §§ 263 und 279 StPO gelten auch für das bezirksgerichtliche Verfahren.« Gerechnet in `paragraph263Anwendbar` (im bezirksgerichtlichen Verfahren ebenso: `besteht`).
* **OGH RS0098863** (`ECLI:AT:OGH0002:1927:RS0098863`): »Auf eine strafbare Handlung, die der Angeklagte im Verlaufe des Berufungsverfahrens begeht, sind die Bestimmungen des § 279 (§ 263 StPO) unanwendbar.« Rechtssatz zu früherer Fassung (1927/1963, nennt „§ 279 (§ 263 StPO)“ in der Zählung vor dem Strafprozessreformgesetz). Gerechnet in `paragraph263Anwendbar` (im Berufungsverfahren unanwendbar: `ausgeschlossen`).
* **OGH RS0097258** (`ECLI:AT:OGH0002:1956:RS0097258`): »Richtet sich eine vom Angeklagten in der Hauptverhandlung begangene Beleidigung auch gegen die Person des Richters, so darf dieser sie nicht selbst aburteilen.« Rechtssatz zu früherer Fassung (1956/1968, vor dem Strafprozessreformgesetz). Gerechnet in `richterDarfSelbstAburteilen` (richtet sich die Beleidigung auch gegen den Richter, darf dieser sie nicht selbst aburteilen: `ausgeschlossen`).
* **OGH RS0098910** (`ECLI:AT:OGH0002:1968:RS0098910`): »In zeitlicher Hinsicht erstreckt sich die Disziplinargewalt auf die Dauer der Amtshandlung, in räumlicher Hinsicht auf den Ort ihrer Vornahme, mag diese entweder im Gerichtssaal oder "an Ort und Stelle" erfolgen (Lohsing-Serini S 330 vgl KH 4060). Hieraus ergibt sich, daß die Worte "Gerichtssaal" und Sitzungssaal" in den Bestimmungen der §§ 233, 278 StPO einer ausdehnenden Auslegung zu unterziehen sind, daher die Bestimmungen des § 278 Abs 1 StPO auch für Hauptverhandlungen außerhalb des eigentlichen Gerichtssaales oder Sitzungssaales, sohin auch an Ort und Stelle während der ganzen gerichtlichen Amtshandlung volle Rechtswirkung haben.« Gerechnet in `sofortigeAburteilung` (‚Sitzungssaal‘ in § 278 Abs 1 ist ausdehnend auszulegen und umfasst auch den Ort einer Hauptverhandlung außerhalb des Gerichtssaales: Eingabe `imSitzungssaalOderAmOrtDerVerhandlung`).

Gelesen und nicht übernommen: RS0096683 (Befangenheit durch Verhaftung eines Zeugen: Anschein der Befangenheit, kein Gegenstand dieses Moduls), RS0099065, RS0099070 und RS0099064 (Festnahme, Vorführung und Verhängung der Untersuchungshaft durch den Untersuchungsrichter nach dem früheren Verfahren; die Fassung nennt heute den Einzelrichter des Landesgerichts, der Haftbegriff und die Voraussetzungen der Untersuchungshaft stehen in den Haftmodulen), RS0036917 (ein Unterbrechungsgrund nach dem Muster des § 191 ZPO ist nicht vorgesehen: kein Rechtssatz zu § 277), RS0099055 (Straffreiheit des Zeugen bei Widerruf: Strafrecht, nicht Prozessrecht), RS0099060 (kein Recht des Zeugen auf Protokoll: gehört zum Strafrecht, § 290 StGB), RS0126576 (§ 289 StPO bei Aufhebung eines Schuldspruchs: § 278 StGB, nicht § 278 StPO), RS0098793 (Privatanklage nach dem früheren § 263: heute gilt nach dem Wortlaut des § 263 Abs 4 eine Dreimonatsfrist, siehe `UnzustaendigkeitAusdehnung`).

## Spannungen

* **Rechtssätze zu früheren Fassungen (RS0096356, RS0098879, RS0098863, RS0097258):** Sie stammen aus der Zeit vor dem Strafprozessreformgesetz (der Rechtssatz zu § 277 nennt „§ 9 Abs 1 Z 1“ aF, die zu § 279 die Zählung „§ 279 (§ 263)“). Das Modell rechnet sie nur, soweit der geltende Wortlaut der §§ 277 bis 279 sie trägt (kein Gericht höherer Ordnung, § 263 voll anzuwenden); sie sind in den Docstrings als Rechtssätze zu früherer Fassung gekennzeichnet.
* Keine weitere Spannung zwischen Gesetz und Rechtsprechung gefunden. RS0098910 legt ‚Sitzungssaal‘ ausdehnend aus (auch außerhalb des Gerichtssaales); das ist eine Auslegung des Wortlauts und bleibt Eingabe.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Mit Wahrscheinlichkeit‘ (§ 277):** Ob sich aus der Hauptverhandlung mit Wahrscheinlichkeit ergibt, dass ein Zeuge wissentlich falsch ausgesagt hat, ist eine Wertung und Eingabe; ein Mindestgrad steht nicht im Text.
* **‚Nach geschehener Vorlesung und Genehmigung‘ (§ 277):** Der Text nennt die Unterfertigung als Schritt nach Vorlesung und Genehmigung. Das Modell macht daraus keine Ausschlussnorm: Ohne Vorlesung und Genehmigung sagt der Satz nichts (‚nicht geregelt‘).
* **‚Nicht tunlich‘ (§ 278 Abs 2):** Die Tunlichkeit der sofortigen Aburteilung ist eine Wertung; der Text sagt nicht, ob sie auch Voraussetzung des Abs 1 ist. Das Modell liest sie als Voraussetzung der sofortigen Aburteilung, weil Abs 2 für den Fall der Untunlichkeit die Vorführung anordnet.
* **‚Gericht höherer Ordnung‘ (§ 278 Abs 2):** Eingabe; das Modell rechnet die Zuständigkeit nicht (siehe `SachlicheZustaendigkeit`).

## Befunde

* **Das Gericht entscheidet nach seinem Ermessen (`massnahme_277_beispiele`):** Bei der Wahrscheinlichkeit einer falschen Aussage hat der Vorsitzende die Befugnis; ohne sie sagt § 277 nichts.
* **Der Angeklagte ist ausgenommen (`sofortige_aburteilung_beispiele`):** § 278 gilt nach RS0098879 nicht für den Angeklagten; für ihn bleibt § 279 mit § 263.
* **Rechtsmittel ohne aufschiebende Wirkung (`aufschiebung_278_beispiele`):** Gegen ein Urteil nach § 278 Abs 1 hat das Rechtsmittel keine aufschiebende Wirkung, auch wenn die allgemeine Regel (§ 284 Abs 3 Satz 1) sie sonst gibt.

**Annahmen:** Die Wertungen (Wahrscheinlichkeit der falschen Aussage, Tunlichkeit) und die Tatsachen sind Eingaben. Die Zuständigkeit des Gerichts höherer Ordnung ist Eingabe. Der Ort der Handlung gilt als Sitzungssaal, wenn die Hauptverhandlung dort oder am Ort der Amtshandlung stattfindet (RS0098910).

## Mutationstest

Endstand (`tools/mutiere.py`, `-j 2`, 20. Dezember 2026): 38 Mutanten, 37 gültig, 36 getötet, 1 überlebt, 1 ungültig. Der Überlebende vertauscht nur die Operanden von `Wertung.oder` (kommutativ, auch mit ‚offen‘) in `vorfuehrungAnDenEinzelrichter`; er ist gleichwertig. Definition ohne gültigen Mutanten: `bezirksgerichtReaktion`.

## Nicht modelliert

Keine Stelle ausgenommen. Die Vorführung ‚dem Einzelrichter des Landesgerichts‘ (§ 277, zweiter Halbsatz) ist der Zielgegenstand der Festnahme und steht in der Beschreibung von `Massnahme277.festnehmenUndVorfuehren`; ein eigener Rechenschritt wäre eine Konstante.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 277, 278, 279 StPO, OGH RS0096356, RS0099086, RS0099076, RS0098879, RS0098859, RS0098863, RS0097258, RS0098910 | `massnahme_277_beispiele`, `sofortige_aburteilung_beispiele`, `aufschiebung_278_beispiele`, `paragraph279_beispiele`

namespace AustrianLawLean.StPO.ZwischenfaelleHauptverhandlung

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StPO.AntragEinstellung (vonWertungVerbot)
open AustrianLawLean.StPO.SachlicheZustaendigkeit (Hauptverfahrensgericht)
open AustrianLawLean.StPO.UnzustaendigkeitAusdehnung (Antragsteller ausdehnungMoeglich)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## § 277: Falsche Zeugenaussage -/

/-- Was der Vorsitzende bei der Wahrscheinlichkeit einer wissentlich falschen Zeugenaussage tun kann. -/
inductive Massnahme277 where
  /-- Ein Protokoll über die Aussage aufnehmen. -/
  | protokollAufnehmen
  /-- Das Protokoll nach geschehener Vorlesung und Genehmigung vom Zeugen unterfertigen lassen. -/
  | unterfertigenLassen
  /-- Den Zeugen festnehmen und dem Einzelrichter des Landesgerichts vorführen lassen. -/
  | festnehmenUndVorfuehren
  deriving DecidableEq, Repr

/-- § 277: Ergibt sich aus der Hauptverhandlung mit Wahrscheinlichkeit, dass ein Zeuge wissentlich falsch ausgesagt habe, so kann der Vorsitzende über dessen Aussage ein Protokoll aufnehmen und nach geschehener Vorlesung und Genehmigung vom Zeugen unterfertigen lassen; er kann den Zeugen auch festnehmen und dem Einzelrichter des Landesgerichts vorführen lassen. Die Wahrscheinlichkeit ist hinreichende Voraussetzung der Befugnis: `ja` gibt `besteht`, `nein` entscheidet nichts (`nichtGeregelt`, kein Umkehrschluss), `offen` bleibt `offen`. Die Unterfertigung setzt Vorlesung und Genehmigung als Handlung voraus: ohne sie sagt der Satz nichts (`nichtGeregelt`).
    * @key p277/t1 -/
def massnahmeNach277 (m : Massnahme277) (wahrscheinlichFalschAusgesagt : Wertung) (vorgelesenUndGenehmigt : Bool) : Ausgang :=
  match m with
  | .protokollAufnehmen | .festnehmenUndVorfuehren => vonWertungHinreichend wahrscheinlichFalschAusgesagt
  | .unterfertigenLassen => if vorgelesenUndGenehmigt then vonWertungHinreichend wahrscheinlichFalschAusgesagt else .nichtGeregelt

/-- Was das Bezirksgericht bei der Wahrscheinlichkeit einer falschen Zeugenaussage tun kann. -/
inductive Reaktion277 where
  /-- Die Vorschrift des § 277 anwenden. -/
  | massnahmeNach277
  /-- Ein Unzuständigkeitsurteil fällen. -/
  | unzustaendigkeitsurteil
  /-- Die Strafsache nach § 9 Abs 1 Z 1 abtreten. -/
  | abtretungNach9Abs1Z1
  deriving DecidableEq, Repr

/-- Rechtsprechung (RS0096356, Rechtssatz zu früherer Fassung: nennt „§ 9 Abs 1 Z 1“ StPO aF) zu § 277: Ergibt sich in der Hauptverhandlung mit Wahrscheinlichkeit, dass ein Zeuge wissentlich falsch ausgesagt hat, so kann das Bezirksgericht die Vorschrift des § 277 anwenden (`besteht`), darf jedoch weder ein Unzuständigkeitsurteil fällen noch die Strafsache abtreten (`ausgeschlossen`). Besteht die Wahrscheinlichkeit nicht, sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 277. -/
def bezirksgerichtReaktion (r : Reaktion277) (wahrscheinlichFalschAusgesagt : Wertung) : Ausgang :=
  match r with
  | .massnahmeNach277 => vonWertungHinreichend wahrscheinlichFalschAusgesagt
  | .unzustaendigkeitsurteil | .abtretungNach9Abs1Z1 => vonWertungVerbot wahrscheinlichFalschAusgesagt

/-- Rechtsprechung (RS0099086) zu § 277: Die Aufnahme eines abgesonderten Protokolls liegt im Ermessen des Vorsitzenden; die Abweisung eines darauf abzielenden Antrags stellt daher keine Nichtigkeit dar (`ausgeschlossen`). Ohne Abweisung sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 277. -/
def abweisungDesProtokollantragsNichtigkeit (antragAufProtokollAbgewiesen : Bool) : Ausgang :=
  if antragAufProtokollAbgewiesen then .ausgeschlossen else .nichtGeregelt

/-- Rechtsprechung (RS0099076) zu § 277: Die antragstellende Partei hat kein Beschwerderecht gegen die Entscheidung des Vorsitzenden nach § 277 (`ausgeschlossen`); ohne eine solche Entscheidung sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 277. -/
def beschwerdeDerAntragstellendenPartei (entscheidungNach277 : Bool) : Ausgang :=
  if entscheidungNach277 then .ausgeschlossen else .nichtGeregelt

/-! ## § 278: Straftat im Sitzungssaal -/

/-- Der Vorfall im Sitzungssaal, wie ihn § 278 Abs 1 beschreibt. -/
structure Vorfall278 where
  /-- Eine strafbare Handlung wurde während der Hauptverhandlung im Sitzungssaal verübt (nach RS0098910 auch am Ort der Verhandlung außerhalb des Gerichtssaales). -/
  imSitzungssaalOderAmOrtDerVerhandlung : Bool
  /-- Der Täter wurde auf frischer Tat betreten. -/
  taeterAufFrischerTatBetreten : Bool
  /-- Der Täter ist der Angeklagte (RS0098879: § 278 gilt für ihn nicht). -/
  taeterIstAngeklagter : Bool
  deriving DecidableEq, Repr

/-- Die Beschreibung des Vorfalls ist erfüllt, und der Täter ist nicht der Angeklagte. -/
def Vorfall278.gegeben (v : Vorfall278) : Bool :=
  v.imSitzungssaalOderAmOrtDerVerhandlung && v.taeterAufFrischerTatBetreten && !v.taeterIstAngeklagter

/-- § 278 Abs 1 Satz 1 mit RS0098879 (Rechtssatz zu früherer Fassung) und RS0098910: Wird während der Hauptverhandlung im Sitzungssaal eine strafbare Handlung verübt und dabei der Täter auf frischer Tat betreten, so kann darüber mit Unterbrechung der Hauptverhandlung oder an deren Schluss auf Antrag des dazu berechtigten Anklägers sowie nach Vernehmung des Beschuldigten und der vorhandenen Zeugen vom versammelten Gerichte sogleich abgeurteilt werden. Der Vorfall, der Antrag des berechtigten Anklägers und die Vernehmung (Handlungen, Eingaben) sind Voraussetzungen der Befugnis (`besteht`), die Zuständigkeit des Gerichts (kein Gericht höherer Ordnung, Abs 2) und die Tunlichkeit gehören nach der Lesart des Moduls dazu. Ist der Täter der Angeklagte, gilt § 278 nicht (`ausgeschlossen`, RS0098879). Fehlt eine feststehende Voraussetzung, sagt der Satz nichts (`nichtGeregelt`); ist die Tunlichkeit offen, bleibt das Ergebnis `offen`.
    * @key p278/abs1/satz1 -/
def sofortigeAburteilung (v : Vorfall278) (antragDesBerechtigtenAnklaegers beschuldigterUndZeugenVernommen gerichtHoehererOrdnungZustaendig : Bool)
    (sofortigeAburteilungTunlich : Wertung) : Ausgang :=
  if v.taeterIstAngeklagter then .ausgeschlossen
  else vonWertungHinreichend
    (Wertung.und (Wertung.ofBool (v.gegeben && antragDesBerechtigtenAnklaegers && beschuldigterUndZeugenVernommen && !gerichtHoehererOrdnungZustaendig))
      sofortigeAburteilungTunlich)

/-- § 278 Abs 2: Ist zur Aburteilung ein Gericht höherer Ordnung zuständig oder die sofortige Aburteilung nicht tunlich, so lässt der Vorsitzende den Täter dem Einzelrichter des Landesgerichts vorführen. Bei einem gegebenen Vorfall ist die Pflicht (`besteht`) ausgelöst, wenn ein Gericht höherer Ordnung zuständig ist oder die Tunlichkeit fehlt; ist die Tunlichkeit offen und das Gericht zuständig, bleibt es `offen`; sonst sagt der Absatz nichts (`nichtGeregelt`). Der Angeklagte ist als Täter ausgenommen (RS0098879, Rechtssatz zu früherer Fassung: `ausgeschlossen`).
    * @key p278/abs2 -/
def vorfuehrungAnDenEinzelrichter (v : Vorfall278) (gerichtHoehererOrdnungZustaendig : Bool) (sofortigeAburteilungTunlich : Wertung) : Ausgang :=
  if v.taeterIstAngeklagter then .ausgeschlossen
  else if !(v.imSitzungssaalOderAmOrtDerVerhandlung && v.taeterAufFrischerTatBetreten) then .nichtGeregelt
  else vonWertungHinreichend (Wertung.oder (Wertung.ofBool gerichtHoehererOrdnungZustaendig) (Wertung.nicht sofortigeAburteilungTunlich))

/-- § 278 Abs 1 Satz 2: Rechtsmittel gegen ein solches Urteil haben keine aufschiebende Wirkung. Ist das Urteil eines nach Abs 1, hat das Rechtsmittel keine aufschiebende Wirkung (`some false`), auch wenn die allgemeine Regel sie sonst gibt; sonst gilt die allgemeine Regel (Brücke zu `Beendigung.aufschiebend`, `some true` bei der Anmeldung der Nichtigkeitsbeschwerde, § 284 Abs 3 Satz 1).
    * @key p278/abs1/satz2 -/
def aufschiebendeWirkung278 (urteilNachAbs1 : Bool) (allgemeineRegel : Option Bool) : Option Bool :=
  if urteilNachAbs1 then some false else allgemeineRegel

/-- § 278 Abs 3: Über einen solchen Vorgang ist ein besonderes Protokoll aufzunehmen (Pflicht, `besteht`, wenn ein Vorgang nach Abs 1 oder Abs 2 vorliegt; sonst sagt der Absatz nichts, `nichtGeregelt`).
    * @key p278/abs3 -/
def besonderesProtokoll (vorgangNachAbs1OderAbs2 : Bool) : Ausgang :=
  if vorgangNachAbs1OderAbs2 then .besteht else .nichtGeregelt

/-! ## § 279: Strafbare Handlung des Angeklagten -/

/-- Der Abschnitt des Verfahrens, in dem die Handlung des Angeklagten begangen wurde. -/
inductive Abschnitt279 where
  /-- Die Hauptverhandlung eines Gerichts (RS0098859: auch das Bezirksgericht). -/
  | hauptverhandlung (g : Hauptverfahrensgericht)
  /-- Das Berufungsverfahren (RS0098863). -/
  | berufungsverfahren
  deriving DecidableEq, Repr

/-- § 279 mit RS0098859 und RS0098863 (Rechtssatz zu früherer Fassung): Hat der Angeklagte während der Hauptverhandlung eine strafbare Handlung begangen, so sind die Bestimmungen des § 263 voll anzuwenden. Gilt in jedem Hauptverfahrensgericht, auch im bezirksgerichtlichen (`besteht`); im Berufungsverfahren sind sie unanwendbar (`ausgeschlossen`). Hat der Angeklagte nichts begangen, sagt der Satz nichts (`nichtGeregelt`).
    * @key p279/t1 -/
def paragraph263Anwendbar (angeklagterHatHandlungBegangen : Bool) (a : Abschnitt279) : Ausgang :=
  if !angeklagterHatHandlungBegangen then .nichtGeregelt
  else match a with
    | .hauptverhandlung _ => .besteht
    | .berufungsverfahren => .ausgeschlossen

/-- § 279 (Brücke zu `UnzustaendigkeitAusdehnung.ausdehnungMoeglich`): Wo § 263 voll anzuwenden ist, richtet sich die Möglichkeit der Ausdehnung der Anklage auf die Handlung des Angeklagten nach der Rechnung des § 263 Abs 1 Satz 1; wo § 263 nicht anzuwenden ist oder die Voraussetzung des § 279 fehlt, sagt § 279 nichts (`nichtGeregelt`, ohne Ergebnis). Eingaben: Antragsteller, Verfolgung von Amts wegen, Anwesenheit des Angeklagten.
    * @key p279/t1 -/
def ausdehnungAufHandlungDesAngeklagten (angeklagterHatHandlungBegangen : Bool) (a : Abschnitt279) (antragsteller : Antragsteller)
    (vonAmtsWegenZuVerfolgen angeklagterAnwesend : Bool) : Ausgang :=
  if paragraph263Anwendbar angeklagterHatHandlungBegangen a = .besteht then ausdehnungMoeglich antragsteller vonAmtsWegenZuVerfolgen angeklagterAnwesend
  else .nichtGeregelt

/-- Rechtsprechung (RS0097258, Rechtssatz zu früherer Fassung) zu § 279: Richtet sich eine vom Angeklagten in der Hauptverhandlung begangene Beleidigung auch gegen die Person des Richters, so darf dieser sie nicht selbst aburteilen (`ausgeschlossen`); richtet sie sich nicht gegen ihn, sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 279. -/
def richterDarfSelbstAburteilen (beleidigungRichtetSichAuchGegenDenRichter : Bool) : Ausgang :=
  if beleidigungRichtetSichAuchGegenDenRichter then .ausgeschlossen else .nichtGeregelt

/-! ## Beispiele -/

/-- Beispiele zu § 277 und zur Rechtsprechung: Bei Wahrscheinlichkeit besteht die Befugnis, ohne sie sagt § 277 nichts; die Unterfertigung setzt Vorlesung und Genehmigung voraus; das Bezirksgericht darf nach § 277 vorgehen, aber weder Unzuständigkeit aussprechen noch abtreten; die Abweisung des Antrags und die Beschwerde der Partei sind ausgeschlossen. -/
theorem massnahme_277_beispiele :
    massnahmeNach277 .protokollAufnehmen .ja false = .besteht ∧ massnahmeNach277 .festnehmenUndVorfuehren .ja false = .besteht ∧
    massnahmeNach277 .unterfertigenLassen .ja true = .besteht ∧ massnahmeNach277 .unterfertigenLassen .ja false = .nichtGeregelt ∧
    massnahmeNach277 .protokollAufnehmen .nein true = .nichtGeregelt ∧ massnahmeNach277 .festnehmenUndVorfuehren .offen true = .offen ∧
    bezirksgerichtReaktion .massnahmeNach277 .ja = .besteht ∧ bezirksgerichtReaktion .unzustaendigkeitsurteil .ja = .ausgeschlossen ∧
    bezirksgerichtReaktion .abtretungNach9Abs1Z1 .ja = .ausgeschlossen ∧ bezirksgerichtReaktion .unzustaendigkeitsurteil .nein = .nichtGeregelt ∧
    bezirksgerichtReaktion .abtretungNach9Abs1Z1 .offen = .offen ∧
    abweisungDesProtokollantragsNichtigkeit true = .ausgeschlossen ∧ abweisungDesProtokollantragsNichtigkeit false = .nichtGeregelt ∧
    beschwerdeDerAntragstellendenPartei true = .ausgeschlossen ∧ beschwerdeDerAntragstellendenPartei false = .nichtGeregelt := by
  decide

/-- Ein Vorfall nach § 278 Abs 1: im Sitzungssaal, auf frischer Tat betreten, Täter nicht der Angeklagte. -/
def vorfallBeispiel : Vorfall278 := { imSitzungssaalOderAmOrtDerVerhandlung := true, taeterAufFrischerTatBetreten := true, taeterIstAngeklagter := false }

/-- Beispiele zu § 278: Sofortige Aburteilung mit Antrag, Vernehmung, zuständigem Gericht und Tunlichkeit; fehlt der Antrag, ist ein Gericht höherer Ordnung zuständig, ist die Tunlichkeit verneint oder offen, ist das Ergebnis `nichtGeregelt` bzw. `offen`; ist der Täter der Angeklagte, ist § 278 ausgeschlossen; die Vorführung ist bei höherem Gericht oder Untunlichkeit Pflicht, bei Tunlichkeit sagt Abs 2 nichts; das Protokoll ist bei einem Vorgang aufzunehmen. -/
theorem sofortige_aburteilung_beispiele :
    sofortigeAburteilung vorfallBeispiel true true false .ja = .besteht ∧
    sofortigeAburteilung vorfallBeispiel false true false .ja = .nichtGeregelt ∧
    sofortigeAburteilung vorfallBeispiel true false false .ja = .nichtGeregelt ∧
    sofortigeAburteilung vorfallBeispiel true true true .ja = .nichtGeregelt ∧
    sofortigeAburteilung vorfallBeispiel true true false .nein = .nichtGeregelt ∧
    sofortigeAburteilung vorfallBeispiel true true false .offen = .offen ∧
    sofortigeAburteilung { vorfallBeispiel with taeterIstAngeklagter := true } true true false .ja = .ausgeschlossen ∧
    sofortigeAburteilung { vorfallBeispiel with taeterAufFrischerTatBetreten := false } true true false .ja = .nichtGeregelt ∧
    vorfuehrungAnDenEinzelrichter vorfallBeispiel true .ja = .besteht ∧ vorfuehrungAnDenEinzelrichter vorfallBeispiel false .nein = .besteht ∧
    vorfuehrungAnDenEinzelrichter vorfallBeispiel false .ja = .nichtGeregelt ∧ vorfuehrungAnDenEinzelrichter vorfallBeispiel false .offen = .offen ∧
    vorfuehrungAnDenEinzelrichter { vorfallBeispiel with taeterIstAngeklagter := true } true .nein = .ausgeschlossen ∧
    vorfuehrungAnDenEinzelrichter { vorfallBeispiel with imSitzungssaalOderAmOrtDerVerhandlung := false } true .nein = .nichtGeregelt ∧
    besonderesProtokoll true = .besteht ∧ besonderesProtokoll false = .nichtGeregelt := by
  decide

/-- Beispiele zu § 278 Abs 1 Satz 2 (Brücke zu `Beendigung.aufschiebend`): Beim Urteil nach Abs 1 hat das Rechtsmittel keine aufschiebende Wirkung, obwohl die Anmeldung der Nichtigkeitsbeschwerde beim Kollegialgericht sonst immer aufschiebt (`some true`) und die Berufung dort aufschiebt, wenn der Angeklagte nicht die Freiheitsstrafe antreten will; sonst gilt die allgemeine Regel. -/
theorem aufschiebung_278_beispiele :
    aufschiebendeWirkung278 true (Beendigung.aufschiebend .landesgerichtKollegial .nichtigkeitsbeschwerde false) = some false ∧
    aufschiebendeWirkung278 false (Beendigung.aufschiebend .landesgerichtKollegial .nichtigkeitsbeschwerde false) = some true ∧
    aufschiebendeWirkung278 true (Beendigung.aufschiebend .landesgerichtKollegial .berufung false) = some false ∧
    aufschiebendeWirkung278 false (Beendigung.aufschiebend .landesgerichtKollegial .berufung true) = some false ∧
    aufschiebendeWirkung278 false (Beendigung.aufschiebend .landesgerichtEinzelrichter .nichtigkeitsbeschwerde false) = none := by
  decide

/-- Beispiele zu § 279: Im Hauptverfahren jedes Gerichts, auch beim Bezirksgericht, ist § 263 anzuwenden; im Berufungsverfahren nicht; hat der Angeklagte nichts begangen, sagt § 279 nichts. Die Brücke zu § 263 Abs 1 Satz 1: Der Staatsanwalt kann die Ausdehnung beantragen, wo § 263 gilt; beim Berufungsverfahren sagt § 279 nichts. -/
theorem paragraph279_beispiele :
    paragraph263Anwendbar true (.hauptverhandlung .schoeffengericht) = .besteht ∧ paragraph263Anwendbar true (.hauptverhandlung .bezirksgericht) = .besteht ∧
    paragraph263Anwendbar true .berufungsverfahren = .ausgeschlossen ∧ paragraph263Anwendbar false (.hauptverhandlung .schoeffengericht) = .nichtGeregelt ∧
    ausdehnungAufHandlungDesAngeklagten true (.hauptverhandlung .schoeffengericht) .staatsanwalt true true = .besteht ∧
    ausdehnungAufHandlungDesAngeklagten true (.hauptverhandlung .schoeffengericht) .zurPrivatanklageBerechtigter false true = .besteht ∧
    ausdehnungAufHandlungDesAngeklagten true (.hauptverhandlung .schoeffengericht) .staatsanwalt true false = .ausgeschlossen ∧
    ausdehnungAufHandlungDesAngeklagten true (.hauptverhandlung .schoeffengericht) .andere true true = .nichtGeregelt ∧
    ausdehnungAufHandlungDesAngeklagten true .berufungsverfahren .staatsanwalt true true = .nichtGeregelt ∧
    ausdehnungAufHandlungDesAngeklagten false (.hauptverhandlung .schoeffengericht) .staatsanwalt true true = .nichtGeregelt ∧
    richterDarfSelbstAburteilen true = .ausgeschlossen ∧ richterDarfSelbstAburteilen false = .nichtGeregelt := by
  decide

end AustrianLawLean.StPO.ZwischenfaelleHauptverhandlung
