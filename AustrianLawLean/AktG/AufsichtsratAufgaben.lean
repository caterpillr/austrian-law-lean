import AustrianLawLean.AktG.VorstandVertretung
import AustrianLawLean.GmbHG.Aufsichtsrat30h

/-!
# Aktiengesellschaft: Aufgaben und Rechte des Aufsichtsrats, zustimmungspflichtige Geschäfte (§ 95 AktG)

Das Modul prüft, welche Berichte und Einsichten der Aufsichtsrat verlangen kann, wann er die Hauptversammlung einberufen muss, für welche Geschäfte er
zustimmen soll, wann Optionsberichte zu veröffentlichen sind und ob Mitglieder sich vertreten lassen können. Was nach § 95 Abs 5 ohne Zustimmung
geschieht, bleibt nach außen grundsätzlich gültig (§ 74 Abs 2). Vieles ist wie bei der GmbH gebaut und wird aus `GmbHG.Aufsichtsrat30h` aufgerufen.
Jede Funktion antwortet nur ab dem Beginn der gelesenen Fassung (sonst `none`).

Fassung: RIS, geltende Fassung am 24. Dezember 2026, AktG (Gesetzesnummer `10002070`): § 95 (`NOR40194643`), § 262 (`NOR40279674`).

Zitate:
* **§ 95 AktG:**
  * § 95 Abs 1: „Der Aufsichtsrat hat die Geschäftsführung zu überwachen.“
  * § 95 Abs 2 Satz 1: „Der Aufsichtsrat kann vom Vorstand jederzeit einen Bericht über die Angelegenheiten der Gesellschaft einschließlich ihrer Beziehungen zu einem Konzernunternehmen verlangen.“
  * § 95 Abs 2 Satz 2: „Auch ein einzelnes Mitglied kann einen Bericht, jedoch nur an den Aufsichtsrat als solchen, verlangen; lehnt der Vorstand die Berichterstattung ab, so kann der Bericht nur dann verlangt werden, wenn ein anderes Aufsichtsratsmitglied das Verlangen unterstützt.“
  * § 95 Abs 2 Satz 3: „Der Vorsitzende des Aufsichtsrats kann einen Bericht auch ohne Unterstützung eines anderen Aufsichtsratsmitglieds verlangen.“
  * § 95 Abs 3: „Der Aufsichtsrat kann die Bücher und Schriften der Gesellschaft sowie die Vermögensgegenstände, namentlich die Gesellschaftskasse und die Bestände an Wertpapieren und Waren, einsehen und prüfen, er kann damit auch einzelne Mitglieder oder für bestimmte Aufgaben besondere Sachverständige beauftragen.“
  * § 95 Abs 4: „Der Aufsichtsrat hat eine Hauptversammlung einzuberufen, wenn das Wohl der Gesellschaft es erfordert.“
  * § 95 Abs 5 Satz 1: „Maßnahmen der Geschäftsführung können dem Aufsichtsrat nicht übertragen werden.“
  * § 95 Abs 5 Satz 2: „Folgende Geschäfte sollen jedoch nur mit Zustimmung des Aufsichtsrats vorgenommen werden:“
  * § 95 Abs 5 Z 1: „der Erwerb und die Veräußerung von Beteiligungen (§ 189a Z 2 UGB) sowie der Erwerb, die Veräußerung und die Stillegung von Unternehmen und Betrieben;“
  * § 95 Abs 5 Z 2: „der Erwerb, die Veräußerung und die Belastung von Liegenschaften, soweit dies nicht zum gewöhnlichen Geschäftsbetrieb gehört;“
  * § 95 Abs 5 Z 3: „die Errichtung und die Schließung von Zweigniederlassungen;“
  * § 95 Abs 5 Z 4: „Investitionen, die bestimmte Anschaffungskosten im einzelnen und insgesamt in einem Geschäftsjahr übersteigen;“
  * § 95 Abs 5 Z 5: „die Aufnahme von Anleihen, Darlehen und Krediten, die einen bestimmten Betrag im einzelnen und insgesamt in einem Geschäftsjahr übersteigen;“
  * § 95 Abs 5 Z 6: „die Gewährung von Darlehen und Krediten, soweit sie nicht zum gewöhnlichen Geschäftsbetrieb gehört;“
  * § 95 Abs 5 Z 7: „die Aufnahme und Aufgabe von Geschäftszweigen und Produktionsarten;“
  * § 95 Abs 5 Z 8: „die Festlegung allgemeiner Grundsätze der Geschäftspolitik;“
  * § 95 Abs 5 Z 9: „die Festlegung von Grundsätzen über die Gewährung von Gewinn- oder Umsatzbeteiligungen und Pensionszusagen an leitende Angestellte im Sinne des § 80 Abs. 1;“
  * § 95 Abs 5 Z 10: „die Einräumung von Optionen auf Aktien der Gesellschaft an Arbeitnehmer und leitende Angestellte der Gesellschaft oder eines mit ihr verbundenen Unternehmens sowie an Mitglieder des Vorstands und des Aufsichtsrats von verbundenen Unternehmen;“
  * § 95 Abs 5 Z 11: „die Erteilung der Prokura;“
  * § 95 Abs 5 Z 12 Satz 1: „der Abschluss von Verträgen mit Mitgliedern des Aufsichtsrats, durch die sich diese außerhalb ihrer Tätigkeit im Aufsichtsrat gegenüber der Gesellschaft oder einem Tochterunternehmen (§ 189a Z 7 UGB) zu einer Leistung gegen ein nicht bloß geringfügiges Entgelt verpflichten.“
  * § 95 Abs 5 Z 12 Satz 2: „Dies gilt auch für Verträge mit Unternehmen, an denen ein Aufsichtsratsmitglied ein erhebliches wirtschaftliches Interesse hat;“
  * § 95 Abs 5 Z 13: „die Übernahme einer leitenden Stellung (§ 80) in der Gesellschaft innerhalb von zwei Jahren nach Zeichnung des Bestätigungsvermerks durch den Abschlussprüfer, durch den Konzernabschlussprüfer, durch den Abschlussprüfer eines bedeutenden verbundenen Unternehmens oder durch den den jeweiligen Bestätigungsvermerk unterzeichnenden Wirtschaftsprüfer sowie eine für ihn tätige Person, die eine maßgeblich leitende Funktion bei der Prüfung ausgeübt hat, soweit dies nicht gemäß § 271c UGB untersagt ist;“
  * § 95 Abs 5 Z 14: „Maßnahmen, mit denen der Vorstand von einer ihm gemäß § 102 Abs. 3 oder 4 erteilten Ermächtigung Gebrauch macht;“
  * § 95 Abs 5 Z 15: „der Antrag auf Zulassung von Aktien der Gesellschaft zum Handel an einer anerkannten Börse im Sinn des § 3 sowie der Antrag auf Widerruf einer solchen Zulassung.“
  * § 95 Abs 5 Schlussteil Satz 1: „Zu den in den Z 1 und 2 genannten Geschäften kann die Satzung oder der Aufsichtsrat Betragsgrenzen festsetzen, zu den in den Z 4, 5 und 6 genannten Geschäften haben die Satzung oder der Aufsichtsrat eine Betragsgrenze festzusetzen.“
  * § 95 Abs 5 Schlussteil Satz 2: „Die Satzung oder der Aufsichtsrat kann auch anordnen, daß bestimmte Arten von Geschäften nur mit Zustimmung des Aufsichtsrats vorgenommen werden sollen.“
  * § 95 Abs 6: „Sollen Optionen, die mit eigenen Aktien oder mit Aktien von dritten nicht unter § 66 fallenden Personen bedient werden, Arbeitnehmern oder leitenden Angestellten der Gesellschaft oder eines mit ihr verbundenen Unternehmens eingeräumt werden, so hat der Vorstand, sollen sie Vorstandsmitgliedern der Gesellschaft oder eines verbundenen Unternehmens eingeräumt werden, so hat der Aufsichtsrat spätestens zwei Wochen vor Zustandekommen des Aufsichtsratsbeschlusses einen Bericht gemäß § 159 Abs. 2 Z 3 zu veröffentlichen.“
  * § 95 Abs 7 Satz 1: „Die Aufsichtsratsmitglieder können ihre Obliegenheiten nicht durch andere ausüben lassen.“
  * § 95 Abs 7 Satz 2: „Die Satzung kann aber zulassen, daß ein Aufsichtsratsmitglied ein anderes schriftlich mit seiner Vertretung bei einer einzelnen Sitzung betraut; ein so vertretenes Mitglied ist bei der Feststellung der Beschlußfähigkeit einer Sitzung (§ 92 Abs. 5) nicht mitzuzählen.“
  * § 95 Abs 7 Satz 3: „Das Recht, den Vorsitz zu führen, kann nicht übertragen werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen (24. Dezember 2026), `--gericht Justiz`, Rechtssätze ‚AktG §95‘: elf Treffer (zehn gezeigt). Suche nach Rechtssätzen zu ‚zustimmungspflichtige Geschäfte,
Aufsichtsrat‘ null; Entscheidungstexte zu ‚Aufsichtsrat, Zustimmung, § 95 Abs 5‘ 18 Treffer, davon keiner gelesen.

* **OGH RS0133383** (6Ob209/20h, `ECLI:AT:OGH0002:2020:RS0133383`), zu § 95 Abs 5 AktG: »§ 95 Abs 5 AktG regelt den Zustimmungsvorbehalt zwar grundsätzlich nur für die jeweilige Einzelgesellschaft, für Konzernobergesellschaften kann aber eine Ergänzung durch konzernrelevante Geschäfte vorgenommen werden, sodass ein Geschäft einer Tochtergesellschaft dann durch den Aufsichtsrat der Konzernobergesellschaft zu kontrollieren sein kann, wenn sich dieses auch auf die Obergesellschaft auswirkt.«
  Im Modell: als angeordnetes Geschäft (`angeordnet`) zu erfassen; die Konzernreichweite wird nicht geprüft.
* **OGH RS0129740** (6Ob77/14p, `ECLI:AT:OGH0002:2014:RS0129740`), zu §§ 95 Abs 5, 103 Abs 2 AktG: »Das österreichische Aktiengesetz kennt keine initiativen Weisungen anderer Gesellschaftsorgane an den Vorstand«.
  Im Modell: Geschäftsführung kann dem Aufsichtsrat nicht übertragen werden (`uebertragung95`).
* **OGH RS0029522** (8ObA276/94, `ECLI:AT:OGH0002:1994:RS0029522`), zu §§ 74 Abs 2, 95 Abs 5, 97 AktG: »Darüber hinaus verstößt der Übergang der Entscheidungsbefugnis über die Kündigung der Angestellten vom Vorstand auf den Vorsitzenden des Aufsichtsrates gegen zwingendes Aktienrecht.«
  Im Modell: Anwendungsfall von `uebertragung95`.
* **OGH RS0112071** (1Ob11/99w, `ECLI:AT:OGH0002:1999:RS0112071`), zu §§ 75, 84, 95 Abs 2 AktG: »Zu grober Pflichtverletzung zählt auch mangelnde Offenheit gegenüber dem Aufsichtsrat, ist dieser doch zufolge § 95 Abs 2 AktG berechtigt, jederzeit vom Vorstand einen Bericht über die Angelegenheiten der Gesellschaft zu verlangen.«
  Im Modell: Folge im Recht des Vorstandswiderrufs, hier nicht gerechnet.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* Bei den Investitionen, Anleihen und Darlehen und bei der Gewährung von Krediten „haben“ Satzung oder Aufsichtsrat eine Betragsgrenze festzusetzen. Was ohne festgesetzte Grenze gilt, sagt das Gesetz nicht; das Modul rechnet wie bei der GmbH (`GmbHG.Aufsichtsrat30h.zustimmungspflichtig30j`): bei den zwei Grenzen `offen`, bei der Kreditgewährung zustimmungspflichtig. `maengelGrenzen95` zeigt, welche Pflichtgrenzen fehlen.
* Die Zustimmung ist eine innere Pflicht (‚sollen‘); gegen Dritte wirkt sie nur nach den Regeln zu § 74 Abs 2 (`ohneZustimmungGegenDritte95`).

## Befunde

* **Berichte auch für Einzelne (`bericht95_beispiele`):** Jedes Mitglied kann einen Bericht an den ganzen Aufsichtsrat verlangen; lehnt der Vorstand ab, braucht es ein zweites Mitglied. Der Vorsitzende braucht keine Unterstützung.
* **Zustimmung, aber der Vertrag gilt (`ohne_zustimmung_bleibt_gueltig`):** Fehlt die Zustimmung, hat der Vorstand die AG trotzdem gebunden. Wusste der Dritte davon oder drängte es sich geradezu auf, ist der Vertrag schwebend unwirksam; hätte er es nur durch Nachfragen erfahren, ist es offen.
* **Welche Geschäfte (`zustimmung95_beispiele`):** Unternehmenskäufe, Liegenschaften außerhalb des Geschäftsbetriebs, Zweigniederlassungen, Prokura, Börsenzulassung, Verträge mit Aufsichtsratsmitgliedern (über geringfügig), Wechsel des Abschlussprüfers in eine leitende Stellung innerhalb von zwei Jahren.
* **Grundsätze für leitende Angestellte (`z9_nur_leitende`):** Nur Grundsätze über Beteiligungen und Pensionen für leitende Angestellte fallen darunter, nicht solche für den Vorstand.
* **Optionen: zwei Wochen vorher berichten (`optionen95_beispiele`):** Werden Optionen aus eigenen oder fremden Aktien eingeräumt, muss spätestens zwei Wochen vor dem Beschluss des Aufsichtsrats ein Bericht veröffentlicht sein; bei Arbeitnehmern vom Vorstand, bei Vorstandsmitgliedern vom Aufsichtsrat.
* **Nicht vertretbar, aber für eine Sitzung (`vertretung95_beispiele`):** Ein Mitglied kann seine Aufgaben nicht delegieren; für eine einzelne Sitzung darf es ein anderes schriftlich betrauen, wenn die Satzung das zulässt. Beim Quorum zählt es dann nicht.

**Annahmen:** (1) Beträge in Cent. (2) Die Zwei-Wochen-Frist vor dem Beschluss ist zurückberechnet (`Fristfunktion.rueckwaerts`): Fällt der rechnerische letzte Tag auf einen Sonn- oder Feiertag, ist zwischen dem vorangehenden Werktag und diesem Tag `offen`. (3) Die Zustimmung nach Abs 5 ist eine Beschränkung der Vertretungsbefugnis im Sinn des § 74.

## Nicht modelliert

* Die Überwachung selbst (Abs 1) und die Prüfungspflicht bei Berichten.
* Frühere Fassungen vor 3. Jänner 2018 (`none`). § 95 Abs 5 Z 13 ist auf Verträge anzuwenden, die nach dem 31. Mai 2008 geschlossen werden (§ 262 Abs 14).
* @nicht-modelliert p95/abs1: Allgemeine Überwachungsaufgabe, ohne eigene Rechenfrage.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 95 AktG, OGH RS0133383, RS0129740, RS0029522, RS0112071 | `ohne_zustimmung_bleibt_gueltig`, `zustimmung95_beispiele`, `bericht95_beispiele`, `optionen95_beispiele`

namespace AustrianLawLean.AktG.AufsichtsratAufgaben

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (argKalender Fristfunktion)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn)
open AustrianLawLean.AktG.ErwerbFinanzierung (giltAb)
open AustrianLawLean.AktG.VorstandVertretung (wirkungGegenDritte74 Aussenwirkung74)
open AustrianLawLean.GmbHG.Aufsichtsrat30h (Verlangender30j Gegenstand30j berichtsverlangen30j Grenzen30j Geschaeft30j zustimmungspflichtig30j
  Pruefer30j leitendeStellung30j Folge30j11 Aufgabe30j Ausuebender30j ausuebungDurchAndere30j beschlussfaehigMitVertretung30j)

/-- Beginn der gelesenen Fassung des § 95. -/
def beginn95 : Datum := ⟨2018, 1, 3⟩

/-! ## Überwachung, Bericht, Einsicht, Hauptversammlung (Abs 2 bis 4) -/

/-- **§ 95 Abs 2:** Kann der Bericht verlangt werden? Wie bei der GmbH (`berichtsverlangen30j`): der Aufsichtsrat jederzeit, ein einzelnes Mitglied nur
    an den Aufsichtsrat als solchen und bei Ablehnung mit Unterstützung, der Vorsitzende ohne.
    * @key p95/abs2/satz1
    * @key p95/abs2/satz2
    * @key p95/abs2/satz3 -/
def berichtsverlangen95 (tag : Datum) (wer : Verlangender30j) (g : Gegenstand30j) (anDenAufsichtsratAlsSolchen abgelehnt : Bool)
    (mitglieder unterstuetzende : Nat) : Option Ausgang :=
  if Datum.lt tag beginn95 then none else berichtsverlangen30j wer g anDenAufsichtsratAlsSolchen abgelehnt mitglieder unterstuetzende

/-- Wer Bücher und Vermögensgegenstände einsehen will. -/
inductive Einsehender95 where
  /-- Der Aufsichtsrat. -/
  | aufsichtsrat
  /-- Ein vom Aufsichtsrat beauftragtes Mitglied. -/
  | beauftragtesMitglied
  /-- Ein vom Aufsichtsrat für bestimmte Aufgaben beauftragter Sachverständiger. -/
  | beauftragterSachverstaendiger
  /-- Ein Mitglied ohne Auftrag. -/
  | mitgliedOhneAuftrag
  deriving DecidableEq, Repr

/-- **§ 95 Abs 3:** Einsicht und Prüfung von Büchern, Schriften und Vermögensgegenständen.
    * @key p95/abs3 -/
def einsichtsrecht95 (tag : Datum) (wer : Einsehender95) : Option Ausgang :=
  giltAb beginn95 tag (match wer with | .mitgliedOhneAuftrag => .nichtGeregelt | _ => .besteht)

/-- **§ 95 Abs 4:** Der Aufsichtsrat hat die Hauptversammlung einzuberufen, wenn das Wohl der Gesellschaft es erfordert.
    * @key p95/abs4 -/
def einberufungHV95 (tag : Datum) (wohlErfordertEs : Wertung) : Option Ausgang :=
  giltAb beginn95 tag (folgeWenn wohlErfordertEs)

/-! ## Geschäftsführung und zustimmungspflichtige Geschäfte (Abs 5) -/

/-- **§ 95 Abs 5 Satz 1:** Maßnahmen der Geschäftsführung können dem Aufsichtsrat nicht übertragen werden.
    * @key p95/abs5/satz1 -/
def uebertragung95 (tag : Datum) (massnahmeDerGeschaeftsfuehrung : Wertung) : Option Ausgang :=
  giltAb beginn95 tag (match massnahmeDerGeschaeftsfuehrung with
    | .ja => .ausgeschlossen
    | .nein => .nichtGeregelt
    | .offen => .offen)

/-- Die Geschäfte, die nur § 95 AktG (nicht § 30j GmbHG) nennt. -/
inductive AktienGeschaeft95 where
  /-- Z 10: Optionen an Arbeitnehmer, leitende Angestellte oder Organmitglieder verbundener Unternehmen. -/
  | optionen
  /-- Z 11: Erteilung der Prokura. -/
  | prokura
  /-- Z 14: Gebrauch von einer Ermächtigung nach § 102 Abs 3 oder 4. -/
  | ermaechtigung102
  /-- Z 15: Antrag auf Zulassung der Aktien zum Börsehandel oder auf Widerruf. -/
  | boersenzulassung
  deriving DecidableEq, Repr

/-- Für wen Grundsätze über Gewinn- oder Umsatzbeteiligungen und Pensionszusagen festgelegt werden. -/
inductive Grundsatzempfaenger95 where
  /-- Leitende Angestellte im Sinn des § 80 Abs 1; ob sie das sind, ist Wertung. -/
  | leitendeAngestellte (istLeitend : Wertung)
  /-- Der Vorstand. -/
  | vorstand
  deriving DecidableEq, Repr

/-- Ein Geschäft nach § 95 Abs 5: die mit § 30j GmbHG gemeinsamen Arten oder eine eigene der AG. -/
inductive Geschaeft95 where
  /-- Z 1 bis 9, Z 12 und angeordnete Arten (wie `Geschaeft30j`). -/
  | wieGmbH (g : Geschaeft30j)
  /-- Z 10, 11, 14 und 15. -/
  | aktien (g : AktienGeschaeft95)
  /-- Z 9 in der AG: Grundsätze nur für leitende Angestellte; die Z 9 der GmbH (`wieGmbH`) nennt auch Geschäftsführer und passt hier nicht. -/
  | grundsaetzeDerVerguetung (fuer : Grundsatzempfaenger95)
  deriving DecidableEq, Repr

/-- **§ 95 Abs 5 Satz 2 und Z 1 bis 12, 14, 15 und Schlussteil Satz 2:** Soll das Geschäft nur mit Zustimmung des Aufsichtsrats vorgenommen werden?
    Die gemeinsamen Arten rechnet `zustimmungspflichtig30j`; die Z 10, 11, 14 und 15 gehören immer dazu. Z 9 erfasst nur Grundsätze für leitende
    Angestellte, nicht für den Vorstand; der GmbH-Fall `.wieGmbH (.grundsaetzeDerVerguetung …)` gibt `none` (für die AG den eigenen Fall nehmen).
    * @key p95/abs5/satz2
    * @key p95/abs5/z1
    * @key p95/abs5/z2
    * @key p95/abs5/z3
    * @key p95/abs5/z4
    * @key p95/abs5/z5
    * @key p95/abs5/z6
    * @key p95/abs5/z7
    * @key p95/abs5/z8
    * @key p95/abs5/z9
    * @key p95/abs5/z10
    * @key p95/abs5/z11
    * @key p95/abs5/z12/satz1
    * @key p95/abs5/z12/satz2
    * @key p95/abs5/z14
    * @key p95/abs5/z15
    * @key p95/abs5/s1/satz2 -/
def zustimmungspflichtig95 (tag : Datum) (gr : Grenzen30j) (g : Geschaeft95) : Option Ausgang :=
  if Datum.lt tag beginn95 then none
  else match g with
    | .wieGmbH (.grundsaetzeDerVerguetung _) => none
    | .wieGmbH w => zustimmungspflichtig30j false gr w
    | .grundsaetzeDerVerguetung (.leitendeAngestellte w) => some (folgeWenn w)
    | .grundsaetzeDerVerguetung .vorstand => some .nichtGeregelt
    | .aktien _ => some .besteht

/-- **§ 95 Abs 5 Z 13:** Leitende Stellung innerhalb von zwei Jahren nach dem Bestätigungsvermerk; Untersagung nach § 271c UGB geht vor
    (`leitendeStellung30j`).
    * @key p95/abs5/z13 -/
def leitendeStellung95 (p : Pruefer30j) (leitendeStellung : Wertung) (oeffentlichesInteresseLitAD fuenffachGross : Bool)
    (zeichnung beginn : Datum) : Option Folge30j11 :=
  if Datum.lt beginn beginn95 then none
  else some (leitendeStellung30j argKalender p leitendeStellung oeffentlichesInteresseLitAD fuenffachGross zeichnung beginn)

/-- Welche Pflichtgrenze fehlt. -/
inductive Grenze95 where
  /-- Z 4 im einzelnen. -/
  | investitionEinzeln
  /-- Z 4 insgesamt. -/
  | investitionInsgesamt
  /-- Z 5 im einzelnen. -/
  | kreditaufnahmeEinzeln
  /-- Z 5 insgesamt. -/
  | kreditaufnahmeInsgesamt
  /-- Z 6. -/
  | kreditgewaehrung
  deriving DecidableEq, Repr

/-- **§ 95 Abs 5 Schlussteil Satz 1:** Für die Z 1 und 2 ‚kann‘, für die Z 4 bis 6 ‚haben‘ Satzung oder Aufsichtsrat eine Betragsgrenze festzusetzen:
    welche Pflichtgrenzen fehlen.
    * @key p95/abs5/s1/satz1 -/
def maengelGrenzen95 (tag : Datum) (gr : Grenzen30j) : Option (List Grenze95) :=
  giltAb beginn95 tag
    ((if gr.z4einzeln.isSome then [] else [.investitionEinzeln])
     ++ (if gr.z4insgesamt.isSome then [] else [.investitionInsgesamt])
     ++ (if gr.z5einzeln.isSome then [] else [.kreditaufnahmeEinzeln])
     ++ (if gr.z5insgesamt.isSome then [] else [.kreditaufnahmeInsgesamt])
     ++ (if gr.z6.isSome then [] else [.kreditgewaehrung]))

/-- Die Zustimmung wirkt nach außen wie eine Beschränkung nach § 74: Wirkt das Fehlen gegen den Dritten? (`wirkungGegenDritte74`, drei Stufen.) -/
def ohneZustimmungGegenDritte95 (tag : Datum) (bekanntOderAufgedraengt beiNachfrageErfahrbar : Wertung) : Option Aussenwirkung74 :=
  if Datum.lt tag beginn95 then none else wirkungGegenDritte74 tag bekanntOderAufgedraengt beiNachfrageErfahrbar

/-! ## Optionenbericht (Abs 6) -/

/-- Wem Optionen eingeräumt werden sollen. -/
inductive Optionsempfaenger95 where
  /-- Arbeitnehmer oder leitende Angestellte der Gesellschaft oder eines verbundenen Unternehmens. -/
  | arbeitnehmer
  /-- Vorstandsmitglieder der Gesellschaft oder eines verbundenen Unternehmens. -/
  | vorstandsmitglied
  /-- Andere. -/
  | andere
  deriving DecidableEq, Repr

/-- Wer den Bericht zu veröffentlichen hat. -/
inductive Berichtspflichtiger95 where
  | vorstand
  | aufsichtsrat
  | niemand
  deriving DecidableEq, Repr

/-- **§ 95 Abs 6:** Wer veröffentlicht den Bericht? Nur bei Optionen, die mit eigenen Aktien oder Aktien Dritter (nicht unter § 66) bedient werden.
    * @key p95/abs6 -/
def berichtspflichtiger95 (tag : Datum) (bedientMitEigenenOderFremdenAktien : Bool) (e : Optionsempfaenger95) : Option Berichtspflichtiger95 :=
  giltAb beginn95 tag
    (if !bedientMitEigenenOderFremdenAktien then .niemand
     else match e with
      | .arbeitnehmer => .vorstand
      | .vorstandsmitglied => .aufsichtsrat
      | .andere => .niemand)

/-- **§ 95 Abs 6:** Ist der Bericht spätestens zwei Wochen vor dem Beschluss des Aufsichtsrats veröffentlicht? Rückwärtsfrist
    (`Fristfunktion.rueckwaerts`): an einem freien Tag zwischen vorangehendem Werktag und rechnerischem Tag `offen`.
    * @key p95/abs6 -/
def optionenberichtRechtzeitig95 (veroeffentlicht beschluss : Datum) : Option Wertung :=
  giltAb beginn95 beschluss ((Fristfunktion.rueckwaerts.ende argKalender (beschluss.toTag - 14)).rechtzeitig veroeffentlicht.toTag)

/-! ## Keine Vertretung (Abs 7) -/

/-- **§ 95 Abs 7 Satz 1 und 3:** Aufgaben nicht übertragbar, außer eine schriftliche Betrauung eines anderen Mitglieds mit einer Sitzung nach Satzung;
    der Vorsitz nie (`ausuebungDurchAndere30j`).
    * @key p95/abs7/satz1
    * @key p95/abs7/satz2
    * @key p95/abs7/satz3 -/
def ausuebungDurchAndere95 (tag : Datum) (a : Aufgabe30j) (wer : Ausuebender30j) (satzungLaesstZu schriftlich : Bool) : Option Ausgang :=
  giltAb beginn95 tag (ausuebungDurchAndere30j a wer satzungLaesstZu schriftlich)

/-- **§ 95 Abs 7 Satz 2 Halbsatz 2:** Vertretene zählen beim Quorum nicht (`beschlussfaehigMitVertretung30j`).
    * @key p95/abs7/satz2 -/
def beschlussfaehigMitVertretung95 (tag : Datum) (mitglieder anwesende vertretene : Nat) (satzungszahl : Option Nat) : Option Ausgang :=
  if Datum.lt tag beginn95 then none else beschlussfaehigMitVertretung30j mitglieder anwesende vertretene satzungszahl

/-! ## Sätze und Beispiele -/

private def heute : Datum := ⟨2026, 12, 24⟩
private def grenzen : Grenzen30j := ⟨some 1000, some 2000, some 500, some 1500, some 600, some 1800, some 100⟩
private def ohneGrenzen : Grenzen30j := ⟨none, none, none, none, none, none, none⟩

/-- Gegen den Dritten, der nichts weiß, wirkt die fehlende Zustimmung nicht. -/
theorem ohne_zustimmung_bleibt_gueltig (tag : Datum) (h : Datum.lt tag beginn95 = false) (h74 : Datum.lt tag AustrianLawLean.AktG.VorstandVertretung.beginn71 = false) :
    ohneZustimmungGegenDritte95 tag .nein .nein = some .bindet := by
  simp [ohneZustimmungGegenDritte95, h, wirkungGegenDritte74, giltAb, h74]

/-- Gewusst oder aufgedrängt und bloß durch Nachfragen erfahrbar sind verschiedene Stufen. -/
theorem ohne_zustimmung_stufen :
    ohneZustimmungGegenDritte95 heute .ja .nein = some .schwebendUnwirksam ∧
    ohneZustimmungGegenDritte95 heute .nein .ja = some .offen := by decide

/-- Berichte: Vorsitzender, einzelnes Mitglied, Ablehnung. -/
theorem bericht95_beispiele :
    berichtsverlangen95 heute .aufsichtsrat .angelegenheitDerGesellschaft true false 6 0 = some .besteht ∧
    berichtsverlangen95 heute .einzelnesMitglied .angelegenheitDerGesellschaft true false 6 0 = some .besteht ∧
    berichtsverlangen95 heute .einzelnesMitglied .angelegenheitDerGesellschaft true true 6 0 = some .ausgeschlossen ∧
    berichtsverlangen95 heute .einzelnesMitglied .angelegenheitDerGesellschaft true true 6 1 = some .besteht ∧
    berichtsverlangen95 heute .einzelnesMitglied .angelegenheitDerGesellschaft false false 6 0 = some .ausgeschlossen ∧
    berichtsverlangen95 heute .vorsitzender .beziehungZuKonzernunternehmen true true 6 0 = some .besteht ∧
    einsichtsrecht95 heute .beauftragtesMitglied = some .besteht ∧
    einsichtsrecht95 heute .mitgliedOhneAuftrag = some .nichtGeregelt ∧
    einberufungHV95 heute .ja = some .besteht ∧
    uebertragung95 heute .ja = some .ausgeschlossen := by decide

/-- Zustimmung: Schwellen, Prokura, Listing, Liegenschaften, fehlende Grenzen, leitende Stellung. -/
theorem zustimmung95_beispiele :
    zustimmungspflichtig95 heute grenzen (.wieGmbH (.unternehmenOderBetrieb 1001)) = some .besteht ∧
    zustimmungspflichtig95 heute grenzen (.wieGmbH (.unternehmenOderBetrieb 1000)) = some .nichtGeregelt ∧
    zustimmungspflichtig95 heute ohneGrenzen (.wieGmbH (.unternehmenOderBetrieb 1)) = some .besteht ∧
    zustimmungspflichtig95 heute grenzen (.wieGmbH .zweigniederlassung) = some .besteht ∧
    zustimmungspflichtig95 heute grenzen (.wieGmbH (.investition 501 1501)) = some .besteht ∧
    zustimmungspflichtig95 heute grenzen (.wieGmbH (.investition 500 1500)) = some .nichtGeregelt ∧
    zustimmungspflichtig95 heute grenzen (.wieGmbH (.liegenschaft .ja 999999)) = some .nichtGeregelt ∧
    zustimmungspflichtig95 heute grenzen (.wieGmbH (.kreditgewaehrung .nein 101)) = some .besteht ∧
    zustimmungspflichtig95 heute grenzen (.wieGmbH (.kreditgewaehrung .nein 100)) = some .nichtGeregelt ∧
    zustimmungspflichtig95 heute grenzen (.aktien .prokura) = some .besteht ∧
    zustimmungspflichtig95 heute grenzen (.aktien .boersenzulassung) = some .besteht ∧
    zustimmungspflichtig95 heute grenzen (.aktien .optionen) = some .besteht ∧
    zustimmungspflichtig95 heute grenzen (.aktien .ermaechtigung102) = some .besteht ∧
    zustimmungspflichtig95 ⟨2018, 1, 2⟩ grenzen (.aktien .prokura) = none ∧
    maengelGrenzen95 heute ohneGrenzen = some [.investitionEinzeln, .investitionInsgesamt, .kreditaufnahmeEinzeln, .kreditaufnahmeInsgesamt, .kreditgewaehrung] ∧
    maengelGrenzen95 heute grenzen = some [] ∧
    leitendeStellung95 .abschlusspruefer .ja false false ⟨2024, 3, 1⟩ ⟨2026, 2, 1⟩ = some .zustimmungspflichtig ∧
    leitendeStellung95 .abschlusspruefer .ja false false ⟨2023, 3, 1⟩ ⟨2026, 2, 1⟩ = some .nichtErfasst := by decide

/-- Optionenbericht: Pflichtiger und 14 Tage. -/
theorem optionen95_beispiele :
    berichtspflichtiger95 heute true .arbeitnehmer = some .vorstand ∧
    berichtspflichtiger95 heute true .vorstandsmitglied = some .aufsichtsrat ∧
    berichtspflichtiger95 heute false .vorstandsmitglied = some .niemand ∧
    optionenberichtRechtzeitig95 ⟨2026, 3, 3⟩ ⟨2026, 3, 17⟩ = some .ja ∧
    optionenberichtRechtzeitig95 ⟨2026, 3, 4⟩ ⟨2026, 3, 17⟩ = some .nein ∧
    optionenberichtRechtzeitig95 ⟨2026, 2, 27⟩ ⟨2026, 3, 15⟩ = some .ja ∧
    optionenberichtRechtzeitig95 ⟨2026, 3, 1⟩ ⟨2026, 3, 15⟩ = some .offen ∧
    optionenberichtRechtzeitig95 ⟨2026, 3, 2⟩ ⟨2026, 3, 15⟩ = some .nein := by decide

/-- Vertretung: nur eine Sitzung, nur ein Mitglied, schriftlich; Quorum ohne Vertretene. -/
theorem vertretung95_beispiele :
    ausuebungDurchAndere95 heute .obliegenheitInEinerSitzung .anderesAufsichtsratsmitglied true true = some .besteht ∧
    ausuebungDurchAndere95 heute .obliegenheitInEinerSitzung .nichtmitglied true true = some .ausgeschlossen ∧
    ausuebungDurchAndere95 heute .vorsitz .anderesAufsichtsratsmitglied true true = some .ausgeschlossen ∧
    beschlussfaehigMitVertretung95 heute 6 2 3 none = some .ausgeschlossen ∧
    beschlussfaehigMitVertretung95 heute 6 3 2 none = some .nichtGeregelt := by decide

/-- Z 9 der AG: nur leitende Angestellte; Grundsätze für den Vorstand fallen nicht darunter, der GmbH-Fall gibt keine Antwort. -/
theorem z9_nur_leitende :
    zustimmungspflichtig95 heute grenzen (.grundsaetzeDerVerguetung (.leitendeAngestellte .ja)) = some .besteht ∧
    zustimmungspflichtig95 heute grenzen (.grundsaetzeDerVerguetung (.leitendeAngestellte .offen)) = some .offen ∧
    zustimmungspflichtig95 heute grenzen (.grundsaetzeDerVerguetung (.leitendeAngestellte .nein)) = some .nichtGeregelt ∧
    zustimmungspflichtig95 heute grenzen (.grundsaetzeDerVerguetung .vorstand) = some .nichtGeregelt ∧
    zustimmungspflichtig95 heute grenzen (.wieGmbH (.grundsaetzeDerVerguetung .ja)) = none := by decide

/-! ## Grenztage und Grenzfälle -/

set_option maxRecDepth 40000 in
/-- Die Antworten zu § 95 gelten ab dem 3. Jänner 2018. -/
theorem grenztage95 :
    (berichtsverlangen95 ⟨2018, 1, 2⟩ .aufsichtsrat .angelegenheitDerGesellschaft true false 5 0).isNone ∧
    (berichtsverlangen95 ⟨2018, 1, 3⟩ .aufsichtsrat .angelegenheitDerGesellschaft true false 5 0).isSome ∧
    (zustimmungspflichtig95 ⟨2018, 1, 2⟩ ohneGrenzen (.wieGmbH .zweigniederlassung)).isNone ∧
    (zustimmungspflichtig95 ⟨2018, 1, 3⟩ ohneGrenzen (.wieGmbH .zweigniederlassung)).isSome ∧
    (ohneZustimmungGegenDritte95 ⟨2018, 1, 2⟩ .nein .nein).isNone ∧
    (ohneZustimmungGegenDritte95 ⟨2018, 1, 3⟩ .nein .nein).isSome ∧
    (berichtspflichtiger95 ⟨2018, 1, 2⟩ true .arbeitnehmer).isNone ∧
    (berichtspflichtiger95 ⟨2018, 1, 3⟩ true .arbeitnehmer).isSome ∧
    (beschlussfaehigMitVertretung95 ⟨2018, 1, 2⟩ 5 3 0 none).isNone ∧
    (beschlussfaehigMitVertretung95 ⟨2018, 1, 3⟩ 5 3 0 none).isSome := by decide

/-- Ohne festgesetzte Grenze ist die Investition offen; andere Optionsempfänger lösen keine Berichtspflicht aus. -/
theorem grenzfaelle95 :
    zustimmungspflichtig95 heute ohneGrenzen (.wieGmbH (.investition 1 2)) = some .offen ∧
    berichtspflichtiger95 heute true .andere = some .niemand := by decide

set_option maxRecDepth 40000 in
/-- Die leitende Stellung wird ab einem Beginn am 3. Jänner 2018 beurteilt. -/
theorem leitendestellung95_grenztag :
    (leitendeStellung95 .abschlusspruefer .ja false false ⟨2017, 3, 1⟩ ⟨2018, 1, 2⟩).isNone ∧
    (leitendeStellung95 .abschlusspruefer .ja false false ⟨2017, 3, 1⟩ ⟨2018, 1, 3⟩).isSome := by decide

end AustrianLawLean.AktG.AufsichtsratAufgaben
