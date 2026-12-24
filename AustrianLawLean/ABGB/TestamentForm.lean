import AustrianLawLean.ABGB.Testierfaehigkeit

/-!
# Formen der letztwilligen Verfügung (§§ 577 bis 580, 583, 584, 587 bis 591 ABGB)

Fassung: RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0. ABGB § 577 (`NOR40279766`), § 578
(`NOR40172855`), § 579 (`NOR40172856`), § 580 (`NOR40172857`), § 583 (`NOR40172860`), § 584
(`NOR40173035`), § 587 (`NOR40172861`), § 588 (`NOR40204926`), § 589 (`NOR40279767`), § 590
(`NOR40172864`), § 591 (`NOR40172865`).

Zitate:
* **§ 577 ABGB:** „Eine letztwillige Verfügung kann nach Maßgabe der folgenden Bestimmungen privat oder
  notariell, mündlich mit Zeugen oder schriftlich mit oder ohne Zeugen errichtet werden.“
* **§ 578 ABGB:** „Wer schriftlich ohne Zeugen letztwillig verfügen will, muss die Verfügung
  eigenhändig schreiben und eigenhändig mit seinem Namen unterschreiben. Die Beisetzung von Ort und
  Datum der Errichtung ist zwar nicht notwendig, aber ratsam.“
* **§ 579 Abs 1 ABGB:** „Eine von ihm nicht eigenhändig geschriebene letztwillige Verfügung muss der
  Verfügende in Gegenwart von drei gleichzeitig anwesenden Zeugen eigenhändig unterschreiben und mit
  einem eigenhändig geschriebenen Zusatz versehen, dass die Urkunde seinen letzten Willen enthält.“
* **§ 579 Abs 2 ABGB:** „Die Zeugen, deren Identität aus der Urkunde hervorgehen muss, haben auf der
  Urkunde mit einem auf ihre Eigenschaft als Zeugen hinweisenden und eigenhändig geschriebenen Zusatz
  zu unterschreiben. Den Inhalt der letztwilligen Verfügung müssen sie nicht kennen.“
* **§ 580 Abs 1 ABGB:** „Wenn der letztwillig Verfügende nicht schreiben kann, muss er statt der
  Unterschrift und des eigenhändigen Zusatzes sein Handzeichen in Gegenwart der in § 579 genannten
  Zeugen eigenhändig setzen und ausdrücklich vor ihnen erklären, dass die Urkunde sein letzter Wille
  ist. […]“
* **§ 580 Abs 2 ABGB:** „Wer nicht lesen kann, muss sich die fremdhändige Verfügung von einem Zeugen
  in Gegenwart der beiden anderen Zeugen, die den Inhalt eingesehen haben, vorlesen lassen und
  bekräftigen, dass dieser seinem Willen entspricht.“
* **§ 583 ABGB:** „Eine letztwillige Verfügung kann weiters vor zwei Notaren oder vor einem Notar und
  zwei Zeugen schriftlich oder mündlich errichtet werden. Die §§ 67 und 70 bis 75 Notariatsordnung sind
  anzuwenden.“
* **§ 584 Abs 1 ABGB:** „Droht aus Sicht des letztwillig Verfügenden unmittelbar die begründete Gefahr,
  dass er stirbt oder die Testierfähigkeit verliert, bevor er seinen letzten Willen auf andere Weise
  zu erklären vermag, so kann er seinen letzten Willen in Gegenwart von zwei Zeugen fremdhändig (§ 579)
  oder mündlich erklären. Eine solche mündliche letztwillige Verfügung muss durch die übereinstimmenden
  Aussagen der Zeugen bestätigt werden, widrigenfalls diese Erklärung des letzten Willens ungültig
  ist.“
* **§ 584 Abs 2 ABGB:** „Ein so erklärter letzter Wille verliert drei Monate nach Wegfall der Gefahr
  seine Gültigkeit und gilt als nicht errichtet. Im Zweifel ist damit auch der durch das Nottestament
  erfolgte Widerruf einer früheren letztwilligen Verfügung (§§ 713 und 714) aufgehoben.“
* **§ 587 ABGB:** „Unmündige Minderjährige, Personen, die auf Grund einer körperlichen oder geistigen
  Beeinträchtigung nicht fähig sind, entsprechend der jeweiligen Testamentsform einen letzten Willen
  zu bezeugen, sowie Personen, die die Sprache des letztwillig Verfügenden nicht verstehen, können
  nicht Zeugen letztwilliger Verfügungen sein. Mündige Minderjährige können nur Zeugen eines
  Nottestaments sein.“
* **§ 588 Abs 1 ABGB:** „Ein Erbe oder Vermächtnisnehmer ist für die ihm zugedachte Zuwendung kein
  fähiger Zeuge, ebenso wenig sein Ehegatte, eingetragener Partner oder Lebensgefährte, seine Eltern,
  Kinder, Geschwister sowie die Eltern, Kinder und Geschwister des Ehegatten, eingetragenen Partners
  oder Lebensgefährten des Erben oder Vermächtnisnehmers.“
* **§ 588 Abs 2 ABGB:** „Zeugnisunfähig sind auch gesetzliche Vertreter, vertretungsbefugte Organe,
  Gesellschafter, Machthaber und Dienstnehmer bedachter Personen oder rechtsfähiger Gesellschaften.“
* **§ 589 ABGB:** „Die Bestimmungen über die Fähigkeit und Unbefangenheit der Zeugen sind auch auf
  Notare anzuwenden, die den letzten Willen aufnehmen.“
* **§ 590 ABGB:** „Der Verfasser einer nicht vom letztwillig Verfügenden handschriftlich geschriebenen
  Erklärung kann zugleich Zeuge sein, ist aber, wenn der Verfügende nicht lesen kann, vom Vorlesen des
  letzten Willens ausgeschlossen.“
* **§ 591 ABGB:** „Für den bedachten Verfasser einer letztwilligen Verfügung und ihm nahestehende
  bedachte Personen oder Gesellschaften gilt § 588 entsprechend.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage `ris.py judikatur "ABGB §579" --gericht Justiz` und `"ABGB §578"` am 4. Dezember 2026.
* **OGH RS0132171** (`ECLI:AT:OGH0002:2018:RS0132171`): »Ein fremdhändiges Testament ist formungültig,
  wenn die Testamentszeugen nicht auf dem Blatt (oder den Blättern) mit dem Text der letztwilligen
  Verfügung, also ‚auf der Urkunde selbst‘ unterschrieben haben. Die Anbringung der Unterschriften auf
  einem zusätzlichen losen und leeren Blatt reicht für die Erfüllung der Formvorschrift nicht aus.«
  Im Modell: `zeugenAufUrkunde`.
* **OGH RS0012464** (`ECLI:AT:OGH0002:1968:RS0012464`): »Die Unterschrift muss am Schluss der
  letztwilligen Erklärung oder doch in einer solchen räumlichen Verbindung zum Text stehen, dass sie
  als Abschluss der letztwilligen Verfügung und nach der Verkehrsauffassung diese deckend angesehen
  werden kann.« Im Modell: `unterschriftAmSchluss` (Rechtsprechungssatz über den Wortlaut hinaus).
* **OGH RS0133647** (`ECLI:AT:OGH0002:2021:RS0133647`): »Ob die Identität der Zeugen aus der Urkunde
  hervorgeht, unterliegt der Beurteilung im Einzelfall.« Im Modell: Parameter `identitaetAusUrkunde`.
* **OGH RS0012507** (`ECLI:AT:OGH0002:1982:RS0012507`, zu § 588 ABGB idF ErbRÄG 2015 und § 594 ABGB aF; 5 Ob 620/82 vom 13.7.1982, zuletzt 2 Ob 78/21s vom 2021): »Die Ungültigkeit der letztwilligen Verfügung
  erfasst jeweils nur die Zuwendung, auf die sich die Unfähigkeit des Zeugen bezieht. Die Zuwendung ist
  gültig, wenn noch andere Zeugen in ausreichender Zahl beigezogen wurden.« Ebenso **2 Ob 84/20x vom
  18.12.2020** (Rn 15): „Nach der daher weiter anwendbaren Rechtsprechung erfasst die Ungültigkeit der
  letztwilligen Verfügung jeweils nur die Zuwendung, auf die sich die Unfähigkeit der Zeugen bezieht
  (RS0012507 [T1]). Enthält die letztwillige Anordnung weitere Verfügungen, auf die sich die von Gesetzes
  wegen angenommene und daher unwiderlegbare Befangenheit der Testamentszeugen nicht erstreckt, sind diese
  Verfügungen formgültig (1 Ob 600/89 mwN).“ Das betrifft die **relative** Zeugnisunfähigkeit nach § 588
  (Bedachte und ihre Angehörigen). Danach macht ein zusätzlicher, nach § 588 zeugnisunfähiger Zeuge das
  Testament nicht insgesamt ungültig, wenn drei fähige Zeugen mitgewirkt haben; das Modell ist hier
  **strenger** (siehe „Annahmen“). Für die absolute Unfähigkeit nach § 587 (zum Beispiel ein
  unmündiger Zeuge) wurde kein Rechtssatz zu überzähligen Zeugen gefunden.
  **Issue #31, teilweise (Stand 9. 12. 2026):** Eine Entscheidung zu einem vierten, **absolut** unfähigen
  Zeugen (§ 587) fand die Volltextsuche in den Entscheidungstexten des OGH nicht (Suchworte
  Testamentszeugen, Zeugnisunfähigkeit, überzählig, vierter, unmündig, blind, gehörlos, Minderjährige, Sprache).
  Gefunden wurde nur:
  * **OGH 1 Ob 705/79 vom 17.10.1979** (SZ 52/148, `JJT_19791017_OGH0002_0010OB00705_7900000_000`,
    zu § 579, § 591 aF, § 594 aF): „Das fremdhändige Testament (§ 579 ABGB) erfordert zu seiner Gültigkeit die
    Zuziehung von drei fähigen Zeugen. Gewisse Personen erkennt das Gesetz als absolut zeugnisunfähig
    (§ 591 ABGB), so Personen unter 18 Jahren, Sinnlose, Blinde, Taube und Stumme.“ Das Testament hatte
    vier Zeugen, zwei galten dem Erstgericht als unfähig (relativ, wegen eines bedachten Vereins); die
    Entscheidung beantwortet die Frage nach dem überzähligen Zeugen nicht. Der Wortlaut „drei fähigen
    Zeugen“ nennt nur die Mindestzahl; ob ein weiterer unfähiger Zeuge schadet, sagt er nicht.
  * **OGH 2 Ob 251/12v vom 25.4.2013** (`JJT_20130425_OGH0002_0020OB00251_12V0000_000`, mündliches Testament,
    § 594 aF): „Zu der hier entscheidungswesentlichen Spezialfrage, ob von drei in diesem Sinne fähigen
    Testamentszeugen auch dann auszugehen ist, wenn ein Erblasser vier Personen als Erben einsetzt [...],
    besteht dagegen keine oberstgerichtliche Judikatur.“ Den Entscheidungen der RS0012507-Kette liegen nach dem OGH
    „nicht vergleichbare Sachverhalte“ zugrunde; er entscheidet für vier zugleich unbestimmt eingesetzte Erben gegen die Gültigkeit; das
    betrifft die relative Unfähigkeit und das mündliche Testament, nicht § 587.
  * **ErläutRV 688 BlgNR XXV. GP** (zu § 588): „Der letzte Satz des bisherigen § 594 zur Sanierung der
    Befangenheit eines Zeugen ist entbehrlich, weil er Selbstverständliches regelt; er kann daher entfallen.“
    Zu § 587 äußern sich die Materialien nur zur Altersgrenze und zum Zweck des Zeugen („den Beweis sichern“),
    nicht zu überzähligen Zeugen.
  Die Frage bleibt offen; das Modell folgt der strengen Lesart. Eine Gegenlesart (eigene Überlegung, kein
  Beleg): § 587 sagt, unfähige Personen „können nicht Zeugen“ sein, § 579 verlangt „drei“ Zeugen, also zählt
  ein unfähiger Dritter nicht mit und schadet nicht.

## Befunde

* **Formgültig ist nicht wirksam (`formgueltig_reicht_nicht_fuer_minderjaehrige`):** Ein formgültiges
  eigenhändiges Testament eines Sechzehnjährigen bleibt unwirksam, weil mündige Minderjährige nach
  § 569 ABGB nur vor dem Notar testieren können. `wirksam` verknüpft beide Prüfungen.
* **Ort und Datum sind kein Gültigkeitserfordernis (`ort_datum_unerheblich`)**, die Zeugen müssen den
  Inhalt nicht kennen (`zeugen_inhalt_unerheblich`; Ausnahme: Bei einem Verfügenden, der nicht lesen kann,
  müssen die beiden anderen Zeugen den Inhalt eingesehen haben, § 580 Abs 2) und der Verfasser darf Zeuge sein
  (`verfasser_allein_kein_hindernis`); ein bedachter Verfasser nicht (`bedachter_verfasser_kein_zeuge`).
* **Drei Zeugen, jeder fähig (`dritter_zeuge_unfaehig_macht_ungueltig`):** Ist einer der drei Zeugen
  zeugnisunfähig, etwa weil er zur Familie des Bedachten gehört, ist das fremdhändige Testament
  formungültig, auch wenn alles andere stimmt. Beim Nottestament genügen mündige Minderjährige als
  Zeugen (`mitgeschriebene_minderjaehrige_zeugen`), beim ordentlichen nicht.
* **Das Nottestament verfällt (`nottestament_verfaellt_nach_drei_monaten`):** Drei Monate nach Wegfall
  der Gefahr gilt es als nicht errichtet; solange die Gefahr dauert, nicht.
* **Prüfung vollständig (`erster_gueltig_iff`, `pruefe_gueltig_iff_fremdhaendig`):** `formgueltig`
  heißt, dass alle Einzelbedingungen erfüllt sind; sonst nennt das Ergebnis den ersten Mangel.

**Annahmen:** Die Reihenfolge der Mängel im Ergebnis ist eine Modellentscheidung; das Gesetz
ordnet die Prüfpunkte nicht. „Drei Zeugen“ heißt im Modell: mindestens drei Zeugen, und jeder mitwirkende Zeuge muss fähig sein
(`pruefe_gueltig_iff_fremdhaendig`); ein vierter, zeugnisunfähiger Zeuge macht das Testament im Modell
also ungültig. Das ist bei einem nach § 588 relativ unfähigen Zeugen mit RS0012507 und 2 Ob 84/20x
nicht vereinbar (dort bleibt die Zuwendung gültig, wenn „noch andere Zeugen in ausreichender Zahl
beigezogen wurden“, und nur die Zuwendung an den Bedachten ist ungültig); für den absolut unfähigen
vierten Zeugen (§ 587) ist die strenge Modellannahme weder belegt noch widerlegt (Issue 31, teilweise;
Fundstellen im Abschnitt „Rechtsprechung“; Beispiele `vierter_zeuge_unmuendig_strenge_lesart`). Das Modell
kennt keine Ungültigkeit einer einzelnen Zuwendung, `formgueltig` gilt immer für das ganze Testament. „Drei Monate
nach Wegfall der Gefahr“ sind ganze Monate; mit dem dritten Monat ist das Nottestament verfallen.

## Nicht modelliert

* Inhalt der letztwilligen Verfügung, Auslegung und Willensmängel (§§ 565 ff).
* Die einzelnen Formerfordernisse der Notariatsordnung (§§ 67, 70 bis 75 NO): Parameter.
* Der Verfügende gilt immer als einsichtsfähig, sobald `wirksam` aufgerufen wird; Testierfähigkeit im
  Einzelnen steht in `Testierfaehigkeit`.
* Mündliche Verfügung vor dem Notar außerhalb von § 583 (§ 569 Satz 2: `Testierfaehigkeit`).
* Die Ungültigkeit nur einzelner Zuwendungen bei relativer Zeugnisunfähigkeit (§ 588; RS0012507,
  2 Ob 84/20x) und damit ein überzähliger zeugnisunfähiger Zeuge neben drei fähigen; das Modell gibt
  `.zeugeUnfaehig` für das ganze Testament.
* Mehr als drei Zeugen, Mitwirkung blinder, tauber oder stummer Personen (§ 587 allgemein:
  Parameter `beeintraechtigt`), verweisende Verfügungen (§ 585), gemeinschaftliche Testamente
  (§ 586), Ausnahmen für Erbverträge.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 577 bis 580, 583, 584, 587 bis 591 ABGB, OGH RS0132171, RS0012464, RS0133647 | `erster_gueltig_iff`, `dritter_zeuge_unfaehig_macht_ungueltig`, `zeugen_auf_losem_blatt_ungueltig`, `nottestament_verfaellt_nach_drei_monaten`, `formgueltig_reicht_nicht_fuer_minderjaehrige`

namespace AustrianLawLean.ABGB.TestamentForm

open Geschaeftsfaehigkeit

/-! ## Zeugen (§§ 587 bis 591) -/

/-- Ein Zeuge oder Notar. -/
structure Zeuge where
  /-- Alter in Jahren (§ 587: unmündige Minderjährige und mündige Minderjährige). -/
  alter : Nat
  /-- § 587: wegen körperlicher oder geistiger Beeinträchtigung nicht fähig, entsprechend der
      Testamentsform einen letzten Willen zu bezeugen. -/
  beeintraechtigt : Bool := false
  /-- § 587: versteht die Sprache des letztwillig Verfügenden. -/
  versteht : Bool := true
  /-- § 588 Abs 1 und 2, § 591: Erbe oder Vermächtnisnehmer, deren nahe Angehörige oder
      Vertreter, Organe, Gesellschafter, Machthaber, Dienstnehmer Bedachter, bedachter Verfasser. -/
  bedachtOderNahestehend : Bool := false
  /-- § 590: Verfasser einer nicht vom Verfügenden geschriebenen Erklärung (kann Zeuge sein). -/
  verfasser : Bool := false
  deriving DecidableEq, Repr

/-- § 587 bis 591: Ist die Person ein fähiger Zeuge? `nottestament` ist wahr beim Nottestament
    (§ 584), wo auch mündige Minderjährige Zeugen sein können (§ 587 Satz 2). Die Eigenschaft
    `verfasser` schadet für sich allein nicht (§ 590). Der Notar steht nach § 589 gleich. -/
def Zeuge.faehig (nottestament : Bool) (z : Zeuge) : Bool :=
  !unmuendig z.alter && (!minderjaehrig z.alter || nottestament) && !z.beeintraechtigt &&
    z.versteht && !z.bedachtOderNahestehend

/-! ## Ergebnis der Formprüfung -/

/-- Der erste festgestellte Formmangel. -/
inductive Mangel where
  /-- § 578: Text nicht eigenhändig geschrieben. -/
  | textNichtEigenhaendig
  /-- §§ 578, 579 Abs 1: Unterschrift mit dem Namen fehlt oder nicht eigenhändig. -/
  | unterschriftFehlt
  /-- RS0012464: Unterschrift nicht am Schluss oder ohne räumlichen Zusammenhang. -/
  | unterschriftNichtAmSchluss
  /-- § 579 Abs 1: Zusatz „letzter Wille“ fehlt oder ist nicht eigenhändig. -/
  | zusatzFehlt
  /-- § 580 Abs 1: Handzeichen und ausdrückliche Erklärung fehlen. -/
  | handzeichenFehlt
  /-- § 579 Abs 1, § 583, § 584: zu wenige Zeugen oder Notare. -/
  | zuWenigeZeugen
  /-- §§ 587 bis 591: ein Zeuge (oder Notar) ist nicht fähig. -/
  | zeugeUnfaehig
  /-- § 579 Abs 1: Zeugen nicht gleichzeitig anwesend. -/
  | nichtGleichzeitig
  /-- § 579 Abs 2, RS0132171: Zeugen haben nicht auf der Urkunde selbst unterschrieben. -/
  | zeugenNichtAufUrkunde
  /-- § 579 Abs 2: Identität der Zeugen geht aus der Urkunde nicht hervor. -/
  | zeugenIdentitaet
  /-- § 579 Abs 2: Zeugenzusatz fehlt oder ist nicht eigenhändig geschrieben. -/
  | zeugenZusatzFehlt
  /-- § 580 Abs 2, § 590: Vorlesen und Bekräftigen fehlt oder der Verfasser hat vorgelesen. -/
  | vorlesenFehlt
  /-- § 583: Besetzung (zwei Notare oder Notar mit zwei Zeugen) nicht erreicht. -/
  | notarBesetzung
  /-- § 583: Vorschriften der Notariatsordnung (§§ 67, 70 bis 75) nicht eingehalten. -/
  | notariatsordnung
  /-- § 584 Abs 1: keine unmittelbare begründete Gefahr. -/
  | keineGefahr
  /-- § 584 Abs 1 Satz 2: mündliche Erklärung nicht durch übereinstimmende Aussagen bestätigt. -/
  | nichtBestaetigt
  /-- § 584 Abs 1, § 579: Form der fremdhändigen Nottestamentsform nicht eingehalten. -/
  | notFremdhaendigForm
  deriving DecidableEq, Repr

/-- Ergebnis: formgültig oder erster Mangel. „Formgültig“ ist noch nicht „wirksam“ (Testierfähigkeit
    und Alter: `wirksam`). -/
inductive Pruefung where
  | formgueltig
  | mangel (m : Mangel)
  deriving DecidableEq, Repr

/-- Erste nicht erfüllte Bedingung einer Liste, sonst `formgueltig`. -/
def erster : List (Bool × Mangel) → Pruefung
  | [] => .formgueltig
  | (ok, m) :: rest => if ok then erster rest else .mangel m

/-- `formgueltig` genau dann, wenn alle Bedingungen der Liste erfüllt sind. -/
theorem erster_gueltig_iff (l : List (Bool × Mangel)) :
    erster l = .formgueltig ↔ ∀ p ∈ l, p.1 = true := by
  induction l with
  | nil => simp [erster]
  | cons p rest ih =>
    obtain ⟨ok, m⟩ := p
    cases ok <;> simp [erster, ih]

/-- Die Pruefung ist formgültig. -/
def Pruefung.istGueltig : Pruefung → Bool
  | .formgueltig => true
  | .mangel _ => false

/-! ## Eigenhändiges Testament (§ 578) -/

/-- Angaben zum eigenhändigen Testament. -/
structure Eigenhaendig where
  /-- § 578: Die Verfügung ist vom Verfügenden eigenhändig geschrieben. -/
  textEigenhaendig : Bool
  /-- § 578: eigenhändig mit seinem Namen unterschrieben. -/
  unterschriftEigenhaendig : Bool
  /-- RS0012464: Unterschrift am Schluss oder in räumlichem Zusammenhang. -/
  unterschriftAmSchluss : Bool := true
  /-- § 578 Satz 2: Ort und Datum stehen auf der Urkunde (nicht notwendig). -/
  ortUndDatum : Bool := false
  deriving DecidableEq, Repr

/-- § 578 ABGB: Prüfung der Form. -/
def pruefeEigenhaendig (e : Eigenhaendig) : Pruefung :=
  erster [(e.textEigenhaendig, .textNichtEigenhaendig),
          (e.unterschriftEigenhaendig, .unterschriftFehlt),
          (e.unterschriftAmSchluss, .unterschriftNichtAmSchluss)]

/-! ## Fremdhändiges Testament (§§ 579, 580, 590) -/

/-- Angaben zum fremdhändigen Testament. -/
structure Fremdhaendig where
  /-- § 579 Abs 1: die Zeugen. -/
  zeugen : List Zeuge
  /-- § 579 Abs 1: drei gleichzeitig anwesende Zeugen. -/
  gleichzeitigAnwesend : Bool := true
  /-- § 580 Abs 1: Der Verfügende kann schreiben. -/
  kannSchreiben : Bool := true
  /-- § 579 Abs 1: eigenhändig unterschrieben, in Gegenwart der Zeugen. -/
  unterschriftEigenhaendig : Bool := true
  /-- § 579 Abs 1: eigenhändig geschriebener Zusatz, die Urkunde enthalte den letzten Willen. -/
  zusatzEigenhaendig : Bool := true
  /-- § 580 Abs 1: Handzeichen vor den Zeugen und ausdrückliche Erklärung (nur wenn nicht
      schreibkundig). -/
  handzeichenUndErklaerung : Bool := false
  /-- § 580 Abs 2: Der Verfügende kann lesen. -/
  kannLesen : Bool := true
  /-- § 580 Abs 2: Vorlesen durch einen Zeugen vor den beiden anderen und Bekräftigung. -/
  vorgelesenUndBekraeftigt : Bool := false
  /-- § 590: Der Vorleser ist der Verfasser. -/
  vorleserIstVerfasser : Bool := false
  /-- § 579 Abs 2, RS0132171: die Zeugen unterschreiben auf der Urkunde selbst. -/
  zeugenAufUrkunde : Bool := true
  /-- § 579 Abs 2: Die Identität der Zeugen geht aus der Urkunde hervor. -/
  identitaetAusUrkunde : Bool := true
  /-- § 579 Abs 2: Zeugenzusatz eigenhändig geschrieben. -/
  zeugenZusatzEigenhaendig : Bool := true
  /-- § 579 Abs 2 Satz 2: Die Zeugen kennen den Inhalt (nicht erforderlich). Nur beim Vorlesen
      (§ 580 Abs 2: „die den Inhalt eingesehen haben“) wird es für die beiden anderen Zeugen verlangt. -/
  zeugenKennenInhalt : Bool := false
  deriving DecidableEq, Repr

/-- § 579 ABGB: Sind mindestens drei Zeugen da und alle fähig? Gezählt werden nur fähige. -/
def Fremdhaendig.faehigeZeugen (f : Fremdhaendig) (not : Bool) : Nat :=
  (f.zeugen.filter (Zeuge.faehig not)).length

/-- §§ 579, 580, 587 bis 591 ABGB: Prüfung der Form. Die Reihenfolge der Mängel ist Modellwahl. -/
def pruefeFremdhaendig (f : Fremdhaendig) : Pruefung :=
  erster [(3 ≤ f.zeugen.length, .zuWenigeZeugen),
          (f.zeugen.all (Zeuge.faehig false), .zeugeUnfaehig),
          (f.gleichzeitigAnwesend, .nichtGleichzeitig),
          (if f.kannSchreiben then f.unterschriftEigenhaendig else f.handzeichenUndErklaerung,
            if f.kannSchreiben then .unterschriftFehlt else .handzeichenFehlt),
          (!f.kannSchreiben || f.zusatzEigenhaendig, .zusatzFehlt),
          (f.kannLesen ||
            (f.vorgelesenUndBekraeftigt && !f.vorleserIstVerfasser && f.zeugenKennenInhalt), .vorlesenFehlt),
          (f.zeugenAufUrkunde, .zeugenNichtAufUrkunde),
          (f.identitaetAusUrkunde, .zeugenIdentitaet),
          (f.zeugenZusatzEigenhaendig, .zeugenZusatzFehlt)]

/-! ## Notarielles Testament (§§ 583, 589) -/

/-- Angaben zur notariellen Verfügung. -/
structure Notariell where
  /-- Zahl der mitwirkenden Notare. -/
  notare : Nat
  /-- § 583: bei nur einem Notar die zwei Zeugen. -/
  zeugen : List Zeuge := []
  /-- § 589: Die Notare sind unbefangen und fähig (wie Zeugen). -/
  notareUnbefangen : Bool := true
  /-- § 583 Satz 2: §§ 67 und 70 bis 75 Notariatsordnung eingehalten; hier Eingabe, gerechnet in `AustrianLawLean.NO.NotariellesTestament`. -/
  notariatsordnungEingehalten : Bool := true
  deriving DecidableEq, Repr

/-- § 583 ABGB: Besetzung zwei Notare, oder ein Notar und zwei Zeugen. -/
def besetzungNotariell (n : Notariell) : Bool :=
  2 ≤ n.notare || (n.notare = 1 && 2 ≤ n.zeugen.length)

/-- §§ 583, 589 ABGB: Prüfung der Form. -/
def pruefeNotariell (n : Notariell) : Pruefung :=
  erster [(besetzungNotariell n, .notarBesetzung),
          (n.notareUnbefangen && n.zeugen.all (Zeuge.faehig false), .zeugeUnfaehig),
          (n.notariatsordnungEingehalten, .notariatsordnung)]

/-! ## Nottestament (§ 584) -/

/-- Art der Erklärung beim Nottestament (§ 584 Abs 1 Satz 1). -/
inductive NotWeise where
  /-- Fremdhändig nach § 579, in Gegenwart von zwei Zeugen. -/
  | fremdhaendig
  /-- Mündlich in Gegenwart von zwei Zeugen. -/
  | muendlich
  deriving DecidableEq, Repr

/-- Angaben zum Nottestament. -/
structure Nottestament where
  /-- § 584 Abs 1: unmittelbare, begründete Gefahr aus Sicht des Verfügenden. -/
  gefahr : Bool
  weise : NotWeise
  /-- § 584 Abs 1: die zwei Zeugen. -/
  zeugen : List Zeuge
  /-- § 584 Abs 1 Satz 2: übereinstimmende Aussagen der Zeugen bestätigen die mündliche Verfügung. -/
  zeugenBestaetigenUebereinstimmend : Bool := false
  /-- § 584 Abs 1, § 579: die Form der fremdhändigen Verfügung ist eingehalten (Zeugenzahl zwei,
      sonst wie § 579; im Einzelnen nicht modelliert). -/
  fremdhaendigeFormEingehalten : Bool := false
  deriving DecidableEq, Repr

/-- § 584 Abs 1 ABGB: Prüfung der Form des Nottestaments. Mündige Minderjährige sind als Zeugen
    zulässig (§ 587 Satz 2). -/
def pruefeNottestament (n : Nottestament) : Pruefung :=
  erster [(n.gefahr, .keineGefahr),
          (2 ≤ n.zeugen.length, .zuWenigeZeugen),
          (n.zeugen.all (Zeuge.faehig true), .zeugeUnfaehig),
          (match n.weise with
            | .muendlich => n.zeugenBestaetigenUebereinstimmend
            | .fremdhaendig => true, .nichtBestaetigt),
          (match n.weise with
            | .fremdhaendig => n.fremdhaendigeFormEingehalten
            | .muendlich => true, .notFremdhaendigForm)]

/-- § 584 Abs 2 Satz 1 ABGB: Besteht das Nottestament noch? `monateSeitWegfall = none`: Die Gefahr
    dauert an. `some m`: Die Gefahr ist vor `m` ganzen Monaten weggefallen; mit dem dritten Monat
    verfällt das Nottestament (ganze Monate, vereinfacht). -/
def nottestamentBesteht (monateSeitWegfall : Option Nat) : Bool :=
  match monateSeitWegfall with
  | none => true
  | some m => decide (m < 3)

/-! ## Gesamt: Form und Testierfähigkeit -/

/-- Eine Verfügung in einer der Formen. -/
inductive Errichtung where
  | eigenhaendig (e : Eigenhaendig)
  | fremdhaendig (f : Fremdhaendig)
  | notariell (n : Notariell)
  | nottestament (n : Nottestament)
  deriving DecidableEq, Repr

/-- Prüfung der Form je nach Art (§§ 578, 579, 583, 584). -/
def pruefe : Errichtung → Pruefung
  | .eigenhaendig e => pruefeEigenhaendig e
  | .fremdhaendig f => pruefeFremdhaendig f
  | .notariell n => pruefeNotariell n
  | .nottestament n => pruefeNottestament n

/-- Die Form aus der Sicht von `Testierfaehigkeit` (§ 569 ABGB). -/
def Errichtung.form : Errichtung → Testierfaehigkeit.Form
  | .eigenhaendig _ => .eigenhaendig
  | .fremdhaendig _ => .fremdhaendig
  | .notariell _ => .muendlichNotar
  | .nottestament _ => .nottestament

/-- Das Nottestament ist nur bei Gefahr ein Notfall im Sinn von `Testierfaehigkeit`. -/
def Errichtung.notfall : Errichtung → Bool
  | .nottestament n => n.gefahr
  | _ => false

/-- Wirksam bei Errichtung: Testierfähigkeit nach Alter und Form (`Testierfaehigkeit.wirksam`) und
    formgültig nach diesem Modul. `notarProtokoll` ist § 569 Satz 3 und 4 (Protokoll über die
    Prüfung bei mündigen Minderjährigen). -/
def wirksam (alter : Nat) (einsichtsfaehig notarProtokoll : Bool) (e : Errichtung) : Bool :=
  Testierfaehigkeit.Testament.wirksam ⟨alter, einsichtsfaehig, e.form, notarProtokoll, e.notfall⟩
    && (pruefe e).istGueltig

/-! ## Sätze -/

/-- § 578 Satz 2: Ob Ort und Datum auf der Urkunde stehen, ändert an der Form nichts. -/
theorem ort_datum_unerheblich (e : Eigenhaendig) (b : Bool) :
    pruefeEigenhaendig { e with ortUndDatum := b } = pruefeEigenhaendig e := rfl

/-- § 579 Abs 2 Satz 2: Ob die Zeugen den Inhalt kennen, ändert an der Form nichts, wenn der
    Verfügende lesen kann. (Kann er nicht lesen, verlangt § 580 Abs 2, dass die beiden anderen Zeugen den
    Inhalt eingesehen haben: `vorlesen_braucht_eingesehenen_inhalt`.) -/
theorem zeugen_inhalt_unerheblich (f : Fremdhaendig) (b : Bool) (h : f.kannLesen = true) :
    pruefeFremdhaendig { f with zeugenKennenInhalt := b } = pruefeFremdhaendig f := by
  simp [pruefeFremdhaendig, h]

/-- § 590: Der Verfasser darf Zeuge sein; `verfasser` allein ändert die Fähigkeit nicht. -/
theorem verfasser_allein_kein_hindernis (z : Zeuge) (not b : Bool) :
    ({ z with verfasser := b } : Zeuge).faehig not = z.faehig not := rfl

/-- § 591 mit § 588: Ein bedachter Verfasser ist kein fähiger Zeuge. -/
theorem bedachter_verfasser_kein_zeuge (z : Zeuge) (not : Bool)
    (_h : z.verfasser = true) (hb : z.bedachtOderNahestehend = true) : z.faehig not = false := by
  simp [Zeuge.faehig, hb]

/-- Genau dann formgültig, wenn alle Einzelbedingungen erfüllt sind. Für das fremdhändige
    Testament: drei fähige Zeugen sind nötig, und alle Zeugen müssen fähig sein. -/
theorem pruefe_gueltig_iff_fremdhaendig (f : Fremdhaendig) :
    pruefeFremdhaendig f = .formgueltig → 3 ≤ f.zeugen.length ∧ f.zeugen.all (Zeuge.faehig false) = true := by
  intro h
  have := (erster_gueltig_iff _).1 h
  exact ⟨by simpa using this (3 ≤ f.zeugen.length, .zuWenigeZeugen) (by simp),
         this (f.zeugen.all (Zeuge.faehig false), .zeugeUnfaehig) (by simp)⟩

/-- Muster für das fremdhändige Testament: drei fähige Zeugen, alles in Ordnung. -/
def dreiZeugen : List Zeuge := [{ alter := 30 }, { alter := 45 }, { alter := 52 }]

/-- Beispiel: Das Muster ist formgültig; mit einem zeugnisunfähigen dritten Zeugen (Ehefrau des
    Erben, § 588 Abs 1) ist dasselbe Testament formungültig und nennt den Mangel. -/
theorem dritter_zeuge_unfaehig_macht_ungueltig :
    pruefeFremdhaendig { zeugen := dreiZeugen } = .formgueltig ∧
    pruefeFremdhaendig
      { zeugen := [{ alter := 30 }, { alter := 45 }, { alter := 52, bedachtOderNahestehend := true }] }
      = .mangel .zeugeUnfaehig := by
  decide

/-- Issue #31 (offen, Lesart des Modells): Ein vierter, absolut unfähiger Zeuge (unmündig, § 587) macht das
    fremdhändige Testament im Modell formungültig (`.zeugeUnfaehig`); mit vier fähigen Zeugen ist es
    formgültig. Ob der OGH bei einem überzähligen unfähigen Zeugen anders entscheidet, ist nicht
    entschieden (siehe „Rechtsprechung“, Issue #31). Beide Ausgänge werden erreicht. -/
theorem vierter_zeuge_unmuendig_strenge_lesart :
    pruefeFremdhaendig { zeugen := dreiZeugen ++ [{ alter := 12 }] } = .mangel .zeugeUnfaehig ∧
    pruefeFremdhaendig { zeugen := dreiZeugen ++ [{ alter := 40 }] } = .formgueltig := by
  decide

/-- Beispiel: Nur zwei Zeugen (statt drei) genügen für das ordentliche fremdhändige Testament nicht,
    für das Nottestament aber schon. -/
theorem zwei_zeugen_nur_nottestament :
    pruefeFremdhaendig { zeugen := [{ alter := 30 }, { alter := 45 }] } = .mangel .zuWenigeZeugen ∧
    pruefeNottestament { gefahr := true, weise := .muendlich,
                         zeugen := [{ alter := 30 }, { alter := 45 }],
                         zeugenBestaetigenUebereinstimmend := true } = .formgueltig := by
  decide

/-- RS0132171: Unterschreiben die Zeugen auf einem losen Blatt statt auf der Urkunde selbst,
    ist das fremdhändige Testament formungültig. -/
theorem zeugen_auf_losem_blatt_ungueltig :
    pruefeFremdhaendig { zeugen := dreiZeugen, zeugenAufUrkunde := false }
      = .mangel .zeugenNichtAufUrkunde := by
  decide

/-- Eigenhändig: Alle drei Ausgänge (gültig, Text nicht eigenhändig, Unterschrift fehlt). -/
theorem eigenhaendig_ausgaenge :
    pruefeEigenhaendig { textEigenhaendig := true, unterschriftEigenhaendig := true } = .formgueltig ∧
    pruefeEigenhaendig { textEigenhaendig := false, unterschriftEigenhaendig := true }
      = .mangel .textNichtEigenhaendig ∧
    pruefeEigenhaendig { textEigenhaendig := true, unterschriftEigenhaendig := false }
      = .mangel .unterschriftFehlt := by
  decide

/-- § 580: Wer nicht schreiben kann, setzt ein Handzeichen mit Erklärung; wer nicht lesen kann,
    braucht das Vorlesen durch einen Zeugen, der nicht der Verfasser ist (§ 590). -/
theorem schreib_und_lesehilfe :
    pruefeFremdhaendig { zeugen := dreiZeugen, kannSchreiben := false, unterschriftEigenhaendig := false,
                         zusatzEigenhaendig := false, handzeichenUndErklaerung := true } = .formgueltig ∧
    pruefeFremdhaendig { zeugen := dreiZeugen, kannSchreiben := false, unterschriftEigenhaendig := false,
                         zusatzEigenhaendig := false } = .mangel .handzeichenFehlt ∧
    pruefeFremdhaendig { zeugen := dreiZeugen, kannLesen := false, vorgelesenUndBekraeftigt := true,
                         zeugenKennenInhalt := true }
      = .formgueltig ∧
    pruefeFremdhaendig { zeugen := dreiZeugen, kannLesen := false, vorgelesenUndBekraeftigt := true,
                         zeugenKennenInhalt := true, vorleserIstVerfasser := true } = .mangel .vorlesenFehlt := by
  decide

/-- § 580 Abs 2: Wer nicht lesen kann, braucht Vorlesen und Bekräftigen, und die beiden anderen Zeugen
    müssen den Inhalt eingesehen haben; sonst fehlt das Vorlesen im Sinn des Gesetzes. -/
theorem vorlesen_braucht_eingesehenen_inhalt :
    pruefeFremdhaendig { zeugen := dreiZeugen, kannLesen := false, vorgelesenUndBekraeftigt := true }
      = .mangel .vorlesenFehlt := by
  decide

/-- Notarielle Form: Ein Notar mit zwei Zeugen genügt, ein Notar allein nicht. -/
theorem notariell_besetzung :
    pruefeNotariell { notare := 1, zeugen := [{ alter := 30 }, { alter := 40 }] } = .formgueltig ∧
    pruefeNotariell { notare := 2 } = .formgueltig ∧
    pruefeNotariell { notare := 1 } = .mangel .notarBesetzung := by
  decide

/-- § 584: Alle Ausgänge des Nottestaments (gültig, keine Gefahr, nicht bestätigt). -/
theorem nottestament_ausgaenge :
    pruefeNottestament { gefahr := true, weise := .muendlich,
                         zeugen := [{ alter := 30 }, { alter := 45 }],
                         zeugenBestaetigenUebereinstimmend := true } = .formgueltig ∧
    pruefeNottestament { gefahr := false, weise := .muendlich,
                         zeugen := [{ alter := 30 }, { alter := 45 }],
                         zeugenBestaetigenUebereinstimmend := true } = .mangel .keineGefahr ∧
    pruefeNottestament { gefahr := true, weise := .muendlich,
                         zeugen := [{ alter := 30 }, { alter := 45 }] } = .mangel .nichtBestaetigt := by
  decide

/-- § 587 Satz 2: Beim Nottestament dürfen mündige Minderjährige Zeugen sein, beim ordentlichen
    fremdhändigen Testament nicht. -/
theorem mitgeschriebene_minderjaehrige_zeugen :
    pruefeNottestament { gefahr := true, weise := .muendlich,
                         zeugen := [{ alter := 16 }, { alter := 45 }],
                         zeugenBestaetigenUebereinstimmend := true } = .formgueltig ∧
    pruefeFremdhaendig { zeugen := [{ alter := 16 }, { alter := 45 }, { alter := 50 }] }
      = .mangel .zeugeUnfaehig ∧
    pruefeNottestament { gefahr := true, weise := .muendlich,
                         zeugen := [{ alter := 12 }, { alter := 45 }],
                         zeugenBestaetigenUebereinstimmend := true } = .mangel .zeugeUnfaehig := by
  decide

/-- § 584 Abs 2: Das Nottestament verfällt drei Monate nach Wegfall der Gefahr, nicht früher. -/
theorem nottestament_verfaellt_nach_drei_monaten :
    nottestamentBesteht none = true ∧ nottestamentBesteht (some 2) = true ∧
    nottestamentBesteht (some 3) = false := by
  decide

/-- Wer länger wartet, hat nie mehr: Besteht das Nottestament nach `m` Monaten, dann auch nach
    weniger. -/
theorem nottestament_besteht_monoton (m n : Nat) (h : n ≤ m)
    (hb : nottestamentBesteht (some m) = true) : nottestamentBesteht (some n) = true := by
  simp [nottestamentBesteht] at hb ⊢
  omega

/-- Formgültig reicht nicht: Ein formgültiges eigenhändiges Testament eines Sechzehnjährigen ist
    unwirksam (§ 569), das eines Achtzehnjährigen wirksam; unter 14 nie. -/
theorem formgueltig_reicht_nicht_fuer_minderjaehrige :
    let e : Errichtung := .eigenhaendig { textEigenhaendig := true, unterschriftEigenhaendig := true }
    pruefe e = .formgueltig ∧ wirksam 16 true false e = false ∧ wirksam 18 true false e = true ∧
    wirksam 13 true false e = false := by
  decide

/-- Ohne Einsichtsfähigkeit ist auch eine formgültige Verfügung nicht wirksam, und umgekehrt
    macht die Testierfähigkeit einen Formmangel nicht wett (beide Prüfungen müssen bestehen). -/
theorem wirksam_braucht_beides (alter : Nat) (np : Bool) (e : Errichtung)
    (h : wirksam alter true np e = true) : (pruefe e).istGueltig = true := by
  simp [wirksam] at h
  exact h.2

end AustrianLawLean.ABGB.TestamentForm
