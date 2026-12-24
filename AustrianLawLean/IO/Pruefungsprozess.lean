import AustrianLawLean.IO.Forderungspruefung

/-!
# Klage über bestrittene Forderungen (§§ 110 bis 113 IO)

Fassung: RIS, Insolvenzordnung (Gesetzesnummer `10001736`), geltende Fassung am 24. Dezember 2026, CC BY 4.0. § 110 (`NOR40236958`), § 111 (`NOR40236959`), § 112 (`NOR40236960`), § 113 (`NOR40236961`).

Benachbarte Bestimmungen, hier nur als Eingabe oder Rechengröße: § 131 (`NOR40236970`), § 134 (`NOR40236973`).

* **§ 110 Abs 1:** Wessen Forderung nach Richtigkeit oder Rang streitig bleibt, der kann ihre Feststellung mit Klage „gegen alle Bestreitenden“ verlangen. Die Klage kann „nur auf den Grund, der in der Anmeldung und bei der Prüfungstagsatzung angegeben worden ist, gestützt und nicht auf einen höheren als den dort angegebenen Betrag gerichtet werden“.
* **§ 110 Abs 2:** „Wird eine vollstreckbare Forderung bestritten, so hat der Bestreitende seinen Widerspruch mittels Klage geltend zu machen.“
* **§ 110 Abs 3:** „Gehört die Sache nicht auf den streitigen Rechtsweg“, entscheidet über die Richtigkeit „das zuständige Gericht bzw. die zuständige Behörde“, über den Rang „das Insolvenzgericht“.
* **§ 110 Abs 4 und 5:** Das Insolvenzgericht setzt die Frist; sie „muß wenigstens einen Monat betragen“. Wer bei der Prüfungstagsatzung nicht da war, wird von der Bestreitung verständigt.
* **§ 111:** Für diese Klagen ist „ausschließlich das Insolvenzgericht zuständig“, aber „nicht für Arbeitsrechtssachen nach § 50 ASGG“.
* **§ 112:** Rechtskräftige Entscheidungen wirken „gegenüber allen Insolvenzgläubigern“. Die Kosten sind Massekosten, „insoweit der Insolvenzverwalter an der Bestreitung teilgenommen hat“; hat er das nicht, bekommen die bestreitenden Gläubiger ihre Kosten aus der Masse, soweit ihr „ein Vorteil zugewendet worden ist“.
* **§ 113:** §§ 110 und 112 gelten auch für Prozesse, die schon vor der Eröffnung gegen den Schuldner anhängig waren und unterbrochen sind.
* **§ 131 Abs 3:** Bestrittene Forderungen werden bei der Verteilung nur berücksichtigt, wenn die Klagefrist „noch offen“ ist oder die Klage „spätestens an dem Tage eingebracht worden ist, an dem der Insolvenzverwalter den Antrag auf Verteilung gestellt hat“.
* **§ 131 Abs 4:** „Vollstreckbare Forderungen gelten nur dann als bestritten, wenn der Bestreitende innerhalb der Frist seinen Widerspruch mit Klage geltend gemacht hat.“

## Rechtsprechung

Abfrage am 24. Dezember 2026 nach Norm (Justiz), IO/KO: § 110 17/96, § 111 0/17, § 112 0/5, § 113 4/20; VwGH: § 110 13 zur IO (nicht ausgewertet), sonst 0; VfGH zur IO: je 0. Je Norm sind höchstens die 20 jüngsten Rechtssätze gelesen. Das Gesetz hieß bis 30. Juni 2010 Konkursordnung (KO); Rechtssätze zur KO sind so gekennzeichnet. Im Volltext gelesen: 6 Ob 309/00k, 17 Ob 7/19g, 7 Ob 6/16g, 2 Ob 182/18f, 1 Ob 234/13p, 8 Ob 115/06d, 8 Ob 99/23a, 17 Ob 9/21d, 8 Ob 84/18p, 8 Ob 125/99m, 8 Ob 103/10w, 1 Ob 153/25v, OLG Linz 1 R 73/24x, 11 R 24/25s, OLG Wien 15 R 41/25x, 3 R 29/26w.

* **OGH 17 Ob 7/19g** (2019): Bei einer vollstreckbaren Forderung muss der Bestreitende auch dann klagen, »wenn inhaltlich der Charakter der Forderung als Insolvenzforderung […] strittig war«. **RS0132965:** Ein Rückstandsausweis macht die Forderung vollstreckbar, auch wenn er erst nach der Eröffnung, »aber noch vor Ende der Prüfungstagsatzung« erlassen wurde.
* **OGH RS0065636** (zur KO, zuletzt 2016): Wird »nur die Rangordnung einer vollstreckbaren Forderung bestritten«, klagt der Anmeldende. 17 Ob 7/19g gibt die ältere Rechtsprechung nur für den Streit über die Eigenschaft als Insolvenzforderung auf, stützt sich aber darauf, dass § 110 Abs 2 nicht nach dem Grund der Bestreitung unterscheidet.
* **OGH 7 Ob 6/16g** (2016): Wer klagen muss, ist »ausschließlich durch das Gesetz verteilt, nicht durch richterlichen Beschluss«. Hat der Gläubiger seine Forderung ausdrücklich ohne Hinweis auf einen Titel angemeldet, gilt sie dabei als nicht vollstreckbar.
* **OGH 2 Ob 182/18f, RS0065650** (zuletzt 2018): Streiten die Beteiligten bei einer Abgabe darüber, ob sie eine Insolvenzforderung ist, ist das »einem Rangstreit iSv § 110 Abs 3 IO gleichzuhalten und gehört daher auf den Rechtsweg«.
* **OGH 1 Ob 234/13p, RS0065605** (zur KO, zuletzt 2014): Der Schuldner wird in der Regel nicht geklagt. **6 Ob 309/00k** (zur KO, 2001), entschieden zu einem Absonderungsrecht, zum Prüfungsprozess nur nebenbei mit Hinweis auf 8 Ob 2325/96m: Anders bei Eigenverwaltung im Schuldenregulierungsverfahren; dann führt der Schuldner auch den Prüfungsprozess selbst, »fällt es doch in die Eigenverwaltung des Schuldners, jede angemeldete Forderung anzuerkennen oder zu bestreiten«. **8 Ob 115/06d, RS0121644** (zur KO, 2006): Andere Insolvenzgläubiger können dem Verwalter auch nicht als Nebenintervenienten beitreten.
* **OGH 8 Ob 153/98b, RS0111042** (zur KO, zuletzt 2025): Lassen sich Grund und Höhe aus der Anmeldung nicht ableiten, ist die Klage zurückzuweisen. **RS0103974** (zur KO, zuletzt 2010): Vorbringen im Prozess heilt das nicht, »nur« eine neue Anmeldung. **OLG Linz 1 R 73/24x, RL0000251** (2024): Es genügt, wenn der Gläubiger die Anmeldung nach der Prüfungstagsatzung, aber vor der Klage schlüssig stellt; eine Entscheidung des OGH dazu fehle.
* **OGH 1 Ob 153/25v** (16. Dezember 2025), in derselben Sache wie OLG Linz 1 R 73/24x: »Eine solche Schlüssigstellung durch ergänzendes Vorbringen ist nach der insolvenzrechtlichen Rechtsprechung im Prüfungsprozess durch § 110 IO eben ausgeschlossen«; »Bereits die Forderungsanmeldung hätte daher die anspruchsbegründenden Tatsachen enthalten müssen«. Dass die Klage zulässig war, stand für den OGH bindend fest (§ 42 Abs 3 JN). Ob ein Schreiben an den Verwalter vor der Klage genügen kann, sagt er nicht ausdrücklich: Auch mit dem Schreiben war die Anmeldung hier unschlüssig. »Bloße Ergänzungen im Tatsachenvorbringen« bleiben zulässig, »sofern die Forderung in der Anmeldung bereits eindeutig individualisiert wurde«. **RS0039281** (zuletzt 2025): »Diese Begrenzung der Prüfungsklage ist von Amts wegen jederzeit zu beachten.«
* **OGH 5 Ob 309/86, RS0005737** (zur KO, 1986): »Im Außerstreitverfahren geltend zu machende Ansprüche werden von der Zuständigkeitsregelung des § 111 Abs 1 KO nicht erfaßt.« **RS0008507** (zur KO, zuletzt 1990): Das gilt etwa für die Aufteilung des ehelichen Vermögens.
* **OGH 8 Ob 125/99m, RS0112866** (zur KO, zuletzt 2018), **8 Ob 84/18p** (2018): Wer die Klagefrist versäumt, verliert nicht die Forderung. Solange die Frist läuft, ist der Anteil sicherzustellen. **OLG Wien 3 R 29/26w** (2026): Nach dem Verfahren kann der Prozess gegen den früheren Schuldner weitergehen.
* **OGH 8 Ob 99/23a, RS0134877** (2024): Streit darüber, ob eine festgestellte Forderung später erloschen ist, wird »analog § 110 IO« mit Klage und Frist geklärt.
* **OGH RS0039457** (zur KO, zuletzt 2004): Ist schon ein Prozess anhängig, muss er fortgesetzt werden; einer zweiten Klage »steht die Streitanhängigkeit« entgegen. **RS0036735** (zur KO, zuletzt 2017): Die Fortsetzung geht erst nach der Prüfungstagsatzung und nur, wenn die Forderung bestritten wurde. **RS0041103** (zuletzt 2026): Aus der Klage auf Zahlung wird dann von Gesetzes wegen eine auf Feststellung.
* **OLG Linz 11 R 24/25s** (2025), **OLG Wien 15 R 41/25x** (2026): Prozesskosten nach der Eröffnung sind Masseforderung, solche davor Insolvenzforderung. Die Kosten der Anmeldung selbst ersetzt niemand.

**Materialien** (Auslegungshilfe): ErläutRV 612 BlgNR XXIV. GP zu § 110: Die Änderungen von 2010 ergeben sich nur ‚aus dem Entfall des Anschlusskonkurses und den geänderten Paragraphenbezeichnungen‘.

## Befunde

* **Wer schon ein Urteil hat, muss nicht klagen; klagen muss, wer die Forderung bestreitet** (`io_pruefungsprozess_klaeger`).
* **Hat der Gläubiger ein Urteil und klagt der Bestreitende nicht rechtzeitig, zählt die Forderung bei der Verteilung wie eine unbestrittene** (`io_verteilung_mit_titel`).
* **Die Klage muss gegen alle gehen, die wirksam bestritten haben, gegen den Schuldner aber nur bei Eigenverwaltung ohne Verwalter** (`io_pruefungsprozess_beklagte`).
* **Mehr als angemeldet kann man nicht einklagen** (`io_pruefungsprozess_begehren`).
* **Wer die Klagefrist versäumt, geht bei der nächsten Verteilung leer aus, verliert aber nicht die Forderung** (`io_klagefrist_verteilung`). Klagt er noch, bevor der Verwalter die Verteilung beantragt, zählt er trotzdem mit.
* **Arbeitnehmer klagen beim Arbeits- und Sozialgericht, nicht beim Insolvenzgericht** (`io_pruefungsprozess_gericht`).

## Auslegung

* **Nur der Rang einer vollstreckbaren Forderung ist strittig:** `offen`, wer klagen muss. RS0065636 sagt, der Anmeldende; die Begründung von 17 Ob 7/19g spricht für den Bestreitenden. Sicherheitshalber sollten beide klagen.
* **Titel nach der Prüfungstagsatzung:** Er ändert nicht mehr, wer klagen muss (17 Ob 7/19g).
* **Anmeldung erst nach der Prüfungstagsatzung, aber vor der Klage schlüssig gestellt:** `offen`. OLG Linz 1 R 73/24x lässt es genügen. Dagegen sprechen der Wortlaut, RS0103974 und die Begründung von 1 Ob 153/25v. Wer sichergehen will, meldet neu an.
* **Neuer Grund:** Der Wortlaut schließt ihn aus, auch wenn er schon vor der Klage mitgeteilt wurde. OLG Linz betraf nur die Schlüssigstellung derselben Forderung.
* **Schuldner in Eigenverwaltung, der nur den Rang bestreitet:** Ob er zu klagen ist, ist `offen`, weil offen ist, ob er den Rang überhaupt bestreiten kann.
* **Widerspruch gegen eine vollstreckbare Forderung, solange die Klagefrist läuft** (§ 131 Abs 4): `offen`, wie sie bei einer Verteilung zählt, die der Verwalter in dieser Zeit beantragt. Das Gesetz stellt darauf ab, ob rechtzeitig geklagt wurde, und das steht noch nicht fest.
* **Streit über die Eigenschaft als Insolvenzforderung bei Arbeitsrechtssachen:** § 111 Abs 1 Satz 2 nimmt die ganze Sache aus, auch den Rang.
* **Klagefrist:** Die Mindestdauer ist ab dem Tag gerechnet, an dem der Beschluss dem Gläubiger bekannt wird. Das Gesetz nennt den Beginn nicht.
* **Folgen gegenüber dem Schuldner** (§ 112 Abs 1): Die Bestimmung nennt nur die Insolvenzgläubiger.
* **Mutwillen** (§ 112 Abs 2 Satz 2): Das Gericht „kann“ den Ersatz auferlegen; `besteht` heißt, dass es das darf.

## Zeitlicher Bereich

* § 110 gilt so für Verfahren, die nach dem 30. Juni 2010 eröffnet sind (§ 273 Abs 1, `NOR40118062`); die Verweise in Abs 4 waren davor andere. Die Funktionen kennen diesen Stichtag nicht.

## Nicht modelliert

* Wann ein Prozess unterbrochen ist und wer ihn aufnehmen kann (§§ 7, 8, in `IO.RechtsstreitVerjaehrung`), Sicherstellung und Nachholung bei der Verteilung (§§ 131 bis 134, außer § 131 Abs 3 und 4), Verfahren vor den Behörden, Schiedsverfahren (RS0132420).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 110 bis 113 IO (Prüfungsprozess: wer klagt, gegen wen, wo, wie viel, Frist, Kosten, anhängige Prozesse), OGH 17 Ob 7/19g, 1 Ob 153/25v, 2 Ob 182/18f, 8 Ob 125/99m, 8 Ob 84/18p, OLG Linz 11 R 24/25s | `io_pruefungsprozess_klaeger`, `io_pruefungsprozess_beklagte`, `io_pruefungsprozess_begehren`, `io_pruefungsprozess_gericht`, `io_klagefrist_monat`, `io_klagefrist_verteilung`, `io_verteilung_mit_titel`, `io_pruefungsprozess_kosten`, `io_kosten_bestreitender_glaeubiger`, `io_anhaengiger_prozess`

namespace AustrianLawLean.IO.Pruefungsprozess

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.IO.Forderungspruefung (Person Punkt kannBestreiten)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn)

/-! ## Wer klagt, und gegen wen (§ 110 Abs 1 und 2) -/

/-- Worüber gestritten wird. -/
inductive Streitpunkt where
  /-- Ob es die Forderung gibt und wie hoch sie ist, allein oder zusammen mit dem Rang. -/
  | richtigkeit
  /-- Ob sie eine Insolvenzforderung ist und nicht etwa eine Masseforderung. -/
  | eigenschaft
  /-- Nur der Rang. -/
  | nurRang
  deriving DecidableEq, Repr

/-- Wer klagen muss. -/
inductive Klaeger where
  /-- Der Gläubiger, der angemeldet hat. -/
  | anmelder
  /-- Wer die Forderung bestritten hat. -/
  | bestreitender
  /-- Nicht geklärt. -/
  | offen
  deriving DecidableEq, Repr

/-- § 110 Abs 1 und 2 mit 17 Ob 7/19g: `titel`: Tag, an dem die Forderung vollstreckbar wurde; `none` auch, wenn der Gläubiger den Titel bei Anmeldung und Prüfung nicht genannt hat (7 Ob 6/16g). `pruefungEnde`: Tag, an dem die Prüfungstagsatzung endete; ein Titel vom gleichen Tag muss davor erlassen sein.
    * @key p110/abs1/satz1
    * @key p110/abs2 -/
def klaeger (s : Streitpunkt) (titel : Option Datum) (pruefungEnde : Datum) : Klaeger :=
  if titel.any fun t => Datum.le t pruefungEnde then (if s = .nurRang then .offen else .bestreitender) else .anmelder

/-- Ohne Titel klagt der Gläubiger, mit Titel der andere. Geht es nur um den Rang, ist es mit Titel offen. -/
theorem io_pruefungsprozess_klaeger :
    let e : Datum := ⟨2027, 5, 10⟩
    klaeger .richtigkeit none e = .anmelder ∧ klaeger .richtigkeit (some ⟨2026, 1, 1⟩) e = .bestreitender ∧ klaeger .eigenschaft (some ⟨2027, 5, 10⟩) e = .bestreitender ∧ klaeger .richtigkeit (some ⟨2027, 5, 11⟩) e = .anmelder ∧ klaeger .nurRang (some ⟨2026, 1, 1⟩) e = .offen ∧ klaeger .nurRang none e = .anmelder ∧ klaeger .eigenschaft none e = .anmelder := by
  decide

/-- § 110 Abs 1 Satz 1: Muss sich die Klage auch gegen diese Person richten, die in der Tagsatzung diesen Punkt bestritten hat? Nur, wenn sie ihn bestreiten konnte. Der Schuldner nur, wenn er an der Stelle des Verwalters steht (6 Ob 309/00k), sonst nicht (RS0065605).
    * @key p110/abs1/satz1 -/
def zuKlagen (punkt : Punkt) (p : Person) : Ausgang := if p = .schuldner false then .ausgeschlossen else kannBestreiten p punkt

/-- § 110 Abs 1 Satz 1: Gegen wen ist die Klage zu richten? Zuerst alle, bei denen das feststeht, dann jene, bei denen es offen ist.
    * @key p110/abs1/satz1 -/
def beklagte (punkt : Punkt) (bestreitende : List Person) : List Person × List Person := (bestreitende.filter (zuKlagen punkt · = .besteht), bestreitende.filter (zuKlagen punkt · = .offen))

/-- Verwalter und bestreitender Gläubiger gemeinsam. Der Schuldner nur, wenn er sein Vermögen ohne Verwalter selbst verwaltet. Wer nicht bestreiten durfte, wird nicht geklagt. -/
theorem io_pruefungsprozess_beklagte :
    beklagte .richtigkeit [.verwalter, .schuldner false, .glaeubiger true false false] = ([.verwalter, .glaeubiger true false false], []) ∧ beklagte .richtigkeit [.schuldner false] = ([], []) ∧ beklagte .richtigkeit [.schuldner true] = ([.schuldner true], []) ∧ beklagte .rang [.schuldner true] = ([], [.schuldner true]) ∧
    beklagte .richtigkeit [.verwalter, .glaeubiger false false false, .glaeubiger true false true, .glaeubiger false true false] = ([.verwalter, .glaeubiger false true false], []) := by
  decide

/-- Ob die Klage auf dem beruht, was angemeldet wurde. -/
inductive Anmeldungsgrund where
  /-- Ja: Grund und nötige Tatsachen standen in der Anmeldung, spätestens in der Prüfungstagsatzung. -/
  | rechtzeitig
  /-- Die Forderung war in der Anmeldung eindeutig bestimmt und schlüssig; die Klage ergänzt nur einzelne Tatsachen. -/
  | ergaenzt
  /-- Dieselbe Forderung, aber die nötigen Tatsachen kamen erst nach der Prüfungstagsatzung und vor der Klage. -/
  | schluessigVorKlage
  /-- Dieselbe Forderung, aber die nötigen Tatsachen kamen erst im Prozess oder gar nicht. -/
  | schluessigImProzess
  /-- Ein anderer Grund als der angemeldete, gleich wann er genannt wurde. -/
  | neuerGrund
  deriving DecidableEq, Repr

/-- § 110 Abs 1 Satz 2 mit 1 Ob 153/25v: Kann dieses Begehren im Prüfungsprozess gestellt werden? Beträge in Cent.
    * @key p110/abs1/satz2 -/
def begehrenZulaessig (g : Anmeldungsgrund) (angemeldet begehrt : Nat) : Ausgang :=
  if angemeldet < begehrt then .ausgeschlossen else match g with
    | .rechtzeitig | .ergaenzt => .besteht
    | .schluessigVorKlage => .offen
    | .schluessigImProzess | .neuerGrund => .ausgeschlossen

/-- Höchstens der angemeldete Betrag und nur aus dem angemeldeten Grund. -/
theorem io_pruefungsprozess_begehren :
    begehrenZulaessig .rechtzeitig 500000 500000 = .besteht ∧ begehrenZulaessig .rechtzeitig 500000 500001 = .ausgeschlossen ∧ begehrenZulaessig .ergaenzt 500000 500000 = .besteht ∧ begehrenZulaessig .schluessigImProzess 500000 100000 = .ausgeschlossen ∧ begehrenZulaessig .neuerGrund 500000 100000 = .ausgeschlossen ∧ begehrenZulaessig .schluessigVorKlage 500000 500000 = .offen ∧ begehrenZulaessig .schluessigVorKlage 500000 600000 = .ausgeschlossen := by
  decide

/-! ## Wo entschieden wird (§ 110 Abs 3, § 111) -/

/-- Wohin die Forderung außerhalb der Insolvenz gehört. -/
inductive Sachgebiet where
  /-- Auf den streitigen Rechtsweg, also mit Klage vor die Zivilgerichte. -/
  | streitig
  /-- Arbeitsrechtssache nach § 50 ASGG. -/
  | arbeit
  /-- Nicht auf den streitigen Rechtsweg: vor eine Behörde, etwa Steuern und Sozialversicherungsbeiträge, oder ins Außerstreitverfahren, etwa die Aufteilung des ehelichen Vermögens. -/
  | nichtStreitig
  deriving DecidableEq, Repr

/-- Wer entscheidet. -/
inductive Zustaendig where
  /-- Das Insolvenzgericht. -/
  | insolvenzgericht
  /-- Das Arbeits- und Sozialgericht. -/
  | arbeitsgericht
  /-- Die Behörde oder das Gericht, das sonst zuständig ist. -/
  | sonstZustaendige
  deriving DecidableEq, Repr

/-- § 110 Abs 3 und § 111 Abs 1.
    * @key p110/abs3
    * @key p111/abs1/satz1
    * @key p111/abs1/satz2
    * @nicht-modelliert p111/abs2: Klagen auf Aussonderung, Absonderung und wegen Masseforderungen folgen den allgemeinen Regeln. -/
def zustaendig : Sachgebiet → Streitpunkt → Zustaendig
  | .arbeit, _ => .arbeitsgericht
  | .nichtStreitig, .richtigkeit => .sonstZustaendige
  | .nichtStreitig, .eigenschaft | .nichtStreitig, .nurRang | .streitig, _ => .insolvenzgericht

/-- Lohn beim Arbeitsgericht; über Steuern entscheidet die Behörde, über ihren Rang das Insolvenzgericht. -/
theorem io_pruefungsprozess_gericht :
    zustaendig .streitig .richtigkeit = .insolvenzgericht ∧ zustaendig .streitig .nurRang = .insolvenzgericht ∧ zustaendig .arbeit .richtigkeit = .arbeitsgericht ∧ zustaendig .arbeit .nurRang = .arbeitsgericht ∧ zustaendig .nichtStreitig .richtigkeit = .sonstZustaendige ∧ zustaendig .nichtStreitig .nurRang = .insolvenzgericht ∧ zustaendig .nichtStreitig .eigenschaft = .insolvenzgericht := by
  decide

/-! ## Die Klagefrist (§ 110 Abs 4 und 5) -/

/-- § 110 Abs 4 Satz 2: Ist die gesetzte Frist lang genug? `bekannt`: Tag, an dem der Beschluss dem Gläubiger bekannt wurde, `ende`: letzter Tag der Frist.
    * @key p110/abs4/satz2
    * @nicht-modelliert p110/abs4/satz1: Das Gericht setzt die Fristen und weist auf die Folgen der Versäumung hin. -/
def fristLangGenug (bekannt ende : Datum) : Bool := Datum.le (bekannt.plusMonate 1) ende

/-- § 110 Abs 5: Muss das Gericht den Gläubiger verständigen? `bestritten`: Seine Forderung ist ganz oder zum Teil streitig geblieben.
    * @key p110/abs5 -/
def verstaendigen (bestritten anwesend : Bool) : Ausgang := if bestritten && !anwesend then .besteht else .nichtGeregelt

/-- Mindestens ein Monat. Wer nicht da war, erfährt es vom Gericht. -/
theorem io_klagefrist_monat :
    fristLangGenug ⟨2027, 5, 10⟩ ⟨2027, 6, 10⟩ = true ∧ fristLangGenug ⟨2027, 5, 10⟩ ⟨2027, 6, 9⟩ = false ∧ fristLangGenug ⟨2027, 1, 31⟩ ⟨2027, 2, 28⟩ = true ∧ verstaendigen true false = .besteht ∧ verstaendigen true true = .nichtGeregelt ∧ verstaendigen false false = .nichtGeregelt := by
  decide

/-- Was mit der bestrittenen Forderung bei einer Verteilung geschieht. -/
inductive Verteilung where
  /-- Der Anteil wird sichergestellt, bis entschieden ist. -/
  | sicherstellen
  /-- Sie wird bei dieser Verteilung nicht berücksichtigt; die Forderung selbst bleibt bestehen. -/
  | nichtBeruecksichtigt
  /-- Sie gilt nicht als bestritten und nimmt an der Verteilung teil. -/
  | wieUnbestritten
  /-- Nicht geklärt, weil die Klagefrist des Bestreitenden noch läuft. -/
  | offen
  deriving DecidableEq, Repr

/-- § 131 Abs 3: Für eine bestrittene, nicht vollstreckbare Forderung. `frist`: letzter Tag der Klagefrist, `klage`: Tag der Klage, `antrag`: Tag, an dem der Verwalter die Verteilung beantragt. Für eine Forderung mit Titel gilt `verteilungMitTitel`. -/
def beiVerteilung (frist : Datum) (klage : Option Datum) (antrag : Datum) : Verteilung :=
  if Datum.le antrag frist || klage.any (fun k => Datum.le k antrag) then .sicherstellen else .nichtBeruecksichtigt

/-- Frist bis 10. Juni 2027: Läuft sie noch, oder ist die Klage bis zum Antrag auf Verteilung da, wird der Anteil sichergestellt, auch wenn die Klage verspätet war. -/
theorem io_klagefrist_verteilung :
    let v := beiVerteilung ⟨2027, 6, 10⟩
    v none ⟨2027, 6, 10⟩ = .sicherstellen ∧ v none ⟨2027, 6, 11⟩ = .nichtBeruecksichtigt ∧ v (some ⟨2027, 6, 5⟩) ⟨2027, 9, 1⟩ = .sicherstellen ∧ v (some ⟨2027, 8, 20⟩) ⟨2027, 9, 1⟩ = .sicherstellen ∧ v (some ⟨2027, 9, 1⟩) ⟨2027, 9, 1⟩ = .sicherstellen ∧ v (some ⟨2027, 9, 2⟩) ⟨2027, 9, 1⟩ = .nichtBeruecksichtigt := by
  decide

/-- § 131 Abs 4: Für eine vollstreckbare Forderung, die jemand in der Tagsatzung bestritten hat. `frist`: letzter Tag der Klagefrist für den Bestreitenden, `klage`: Tag seiner Klage, `antrag`: Tag, an dem der Verwalter die Verteilung beantragt. -/
def verteilungMitTitel (frist : Datum) (klage : Option Datum) (antrag : Datum) : Verteilung :=
  if klage.any fun k => Datum.le k frist && Datum.le k antrag then .sicherstellen else if Datum.le antrag frist then .offen else .wieUnbestritten

/-- Frist bis 10. Juni 2027: Hat der Bestreitende bis dahin geklagt, wird der Anteil sichergestellt. Klagt er zu spät oder gar nicht, zählt die Forderung wie eine unbestrittene. -/
theorem io_verteilung_mit_titel :
    let v := verteilungMitTitel ⟨2027, 6, 10⟩
    v (some ⟨2027, 6, 10⟩) ⟨2027, 9, 1⟩ = .sicherstellen ∧ v (some ⟨2027, 6, 11⟩) ⟨2027, 9, 1⟩ = .wieUnbestritten ∧ v none ⟨2027, 6, 11⟩ = .wieUnbestritten ∧ v none ⟨2027, 6, 10⟩ = .offen ∧ v (some ⟨2027, 6, 5⟩) ⟨2027, 6, 5⟩ = .sicherstellen ∧ v (some ⟨2027, 6, 5⟩) ⟨2027, 6, 4⟩ = .offen := by
  decide

/-! ## Kosten (§ 112) -/

/-- Kosten eines Gläubigers, der den Prüfungsprozess gewonnen hat. -/
inductive Kosten where
  /-- Für den Prozess, nach der Eröffnung entstanden. `verwalterBestritt`: Der Verwalter hat an der Bestreitung teilgenommen. -/
  | prozess (verwalterBestritt : Bool)
  /-- Für einen Prozess, vor der Eröffnung entstanden. -/
  | vorEroeffnung
  /-- Für die Anmeldung der Forderung. -/
  | anmeldung
  deriving DecidableEq, Repr

/-- Von wem er sie bekommt. -/
inductive Ersatz where
  /-- Aus der Masse, vor den Insolvenzgläubigern. -/
  | masse
  /-- Als Insolvenzforderung, also nur mit der Quote. -/
  | quote
  /-- Von den unterlegenen Gläubigern, die bestritten haben. -/
  | bestreitende
  /-- Von niemandem. -/
  | keiner
  deriving DecidableEq, Repr

/-- § 112 Abs 2 Satz 1 mit OLG Linz 11 R 24/25s und OLG Wien 15 R 41/25x.
    * @key p112/abs2/satz1
    * @nicht-modelliert p112/abs1: Die rechtskräftige Entscheidung wirkt für alle Insolvenzgläubiger. -/
def ersatz : Kosten → Ersatz
  | .prozess true => .masse
  | .prozess false => .bestreitende
  | .vorEroeffnung => .quote
  | .anmeldung => .keiner

/-- § 112 Abs 2 Satz 2: Kann das Prozessgericht dem Verwalter auferlegen, der Masse die Kosten zu ersetzen? `mutwillig`: Er hat mutwillig bestritten oder prozessiert.
    * @key p112/abs2/satz2 -/
def verwalterErsetzt (mutwillig : Wertung) : Ausgang := folgeWenn mutwillig

/-- Je nach Art der Kosten ein anderer Topf. Der Verwalter zahlt selbst nur bei Mutwillen. -/
theorem io_pruefungsprozess_kosten :
    ersatz (.prozess true) = .masse ∧ ersatz (.prozess false) = .bestreitende ∧ ersatz .vorEroeffnung = .quote ∧ ersatz .anmeldung = .keiner ∧ verwalterErsetzt .ja = .besteht ∧ verwalterErsetzt .nein = .nichtGeregelt ∧ verwalterErsetzt .offen = .offen := by
  decide

/-- § 112 Abs 3: Was bekommt ein Gläubiger aus der Masse, der allein bestritten hat? `vorteil`: was sein Prozess der Masse gebracht hat, in Cent. Hat der Verwalter teilgenommen, gibt Abs 3 nichts.
    * @key p112/abs3 -/
def verguetungCent (verwalterNahmTeil : Bool) (kosten vorteil : Nat) : Nat := if verwalterNahmTeil then 0 else min kosten vorteil

/-- Höchstens der Vorteil der Masse und höchstens die Kosten. -/
theorem io_kosten_bestreitender_glaeubiger : verguetungCent false 300000 100000 = 100000 ∧ verguetungCent false 300000 900000 = 300000 ∧ verguetungCent false 300000 0 = 0 ∧ verguetungCent true 300000 900000 = 0 := by
  decide

/-! ## Schon anhängige Prozesse (§ 113) -/

/-- Was der Gläubiger tun kann. -/
inductive Schritt where
  /-- Zuerst anmelden und die Prüfungstagsatzung abwarten. -/
  | abwarten
  /-- Den unterbrochenen Prozess fortsetzen, jetzt auf Feststellung. -/
  | fortsetzen
  /-- Neu klagen. -/
  | klagen
  /-- Nichts; die Forderung ist festgestellt. -/
  | nichts
  deriving DecidableEq, Repr

/-- § 113 mit § 110 Abs 1: `anhaengig`: Vor der Eröffnung wurde gegen den Schuldner schon geklagt. `geprueft`: Die Forderung ist angemeldet und die Prüfungstagsatzung vorbei. `bestritten`: Sie ist nicht festgestellt. Für eine Forderung ohne Titel.
    * @key p113/t1 -/
def naechsterSchritt (anhaengig geprueft bestritten : Bool) : Schritt :=
  if !geprueft then .abwarten else if !bestritten then .nichts else if anhaengig then .fortsetzen else .klagen

/-- Der alte Prozess wird fortgesetzt; eine zweite Klage ist unzulässig. -/
theorem io_anhaengiger_prozess :
    naechsterSchritt true false true = .abwarten ∧ naechsterSchritt true true true = .fortsetzen ∧ naechsterSchritt false true true = .klagen ∧ naechsterSchritt true true false = .nichts ∧ naechsterSchritt false false false = .abwarten := by
  decide

end AustrianLawLean.IO.Pruefungsprozess
