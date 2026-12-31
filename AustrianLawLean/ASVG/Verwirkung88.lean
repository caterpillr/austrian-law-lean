import AustrianLawLean.ASVG.Pensionsanfall86
import AustrianLawLean.Grundlagen.Fristende

/-!
# Entstehen und Anfall der Leistungen, Verschollenheit und Verwirkung (§§ 85 bis 88 ASVG)

Fassung: RIS, geltende Fassung vom 29. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 85 (`NOR40211060`), § 86
(`NOR40264341`), § 87 (`NOR12093548`), § 88 (`NOR40276430`); Vorfassung `NOR40206224` (historisch).
§ 88 gilt in dieser Fassung ab 1. April 2026; die Vorfassung unterscheidet sich nur im Wortlaut ‚(pensionen)‘. Die Pensionen der Pensionsversicherung
(§ 86 Abs 3) rechnet `ASVG.Pensionsanfall86`.

Zitate:
* **§ 85 Abs 2 ASVG:** „spätestens bis zum Ablauf des nächsten Kalendermonates an die Österreichische Gesundheitskasse übermittelt wurden, es sei denn, dass der Dienstnehmer/die Dienstnehmerin schwer wiegende Gründe für die verspätete Übermittlung nachweist.“
* **§ 86 Abs 4 ASVG:** „wenn innerhalb von zwei Jahren nach Eintritt des Versicherungsfalles weder der Anspruch von Amts wegen festgestellt noch ein Antrag auf Feststellung des Anspruches gestellt wurde“ „wenn dem Versicherten zum Zeitpunkt der späteren Antragstellung oder Einleitung des Verfahrens noch ein Anspruch auf Rentenleistungen zusteht.“
* **§ 87 Abs 1 ASVG:** „Als verschollen gilt hiebei, wessen Aufenthalt länger als ein Jahr unbekannt ist, ohne daß Nachrichten darüber vorliegen“ „Als verschollen gilt nicht, wessen Tod nach den Umständen nicht zweifelhaft ist.“
* **§ 88 Abs 1 ASVG:** „Ein Anspruch auf Geldleistungen aus dem betreffenden Versicherungsfall steht nicht zu“ „derentwegen sie zu einer mehr als einjährigen Freiheitsstrafe rechtskräftig verurteilt worden sind.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

* **OGH RS0118069** (`ECLI:AT:OGH0002:2003:RS0118069`): »Für die Anwendbarkeit der Ausnahmeregelung des § 32 Abs 3 Satz 2 B-SVG (bzw. des § 86 Abs 4 Satz 2 ASVG) ist es erforderlich, dass dem Versicherten zum Zeitpunkt der späteren Antragstellung noch ein Anspruch auf Rentenleistungen zusteht. Hingegen lässt ein erst neu (oder wiederum) entstandener Anspruch eine rückwirkende Gewährung nicht zu.«
* **OGH RS0085252** (`ECLI:AT:OGH0002:1995:RS0085252`): »Für die Entstehung des Anspruchs auf die Leistungen aus der Unfallversicherung ist die Antragstellung auf die Leistung nicht Voraussetzung.«
* **OGH RS0134528** (`ECLI:AT:OGH0002:2023:RS0134528`, 10ObS19/23a): »Eine im Zustand der Zurechnungsunfähigkeit begangene Tat erfüllt nicht die Voraussetzungen des § 88 Abs 1 Z 2 ASVG und führt daher auch nicht zu einer Verwirkung von Ansprüchen.«
* **OGH RS0083744** (`ECLI:AT:OGH0002:1994:RS0083744`): »Eine Person hat den Versicherungsfall nur dann veranlasst, wenn die Handlung ihrer allgemeinen Natur nach für die Herbeiführung eines derartigen Erfolges nicht als völlig ungeeignet erscheinen muss und nicht nur infolge einer ganz außergewöhnlichen Verkettung von Umständen zu einer Bedingung des Versicherungsfalles geworden ist.«
* **OGH RS0113910** (`ECLI:AT:OGH0002:2000:RS0113910`, 10ObS361/99g): »Bei vorsätzlicher Selbstbeschädigung entfällt der Anspruch auf Geldleistungen (Verwirkung des Leistungsanspruches gemäß § 88 ASVG); Sachleistungen sind dagegen zu gewähren.«
* **OGH RS0083754** (`ECLI:AT:OGH0002:1990:RS0083754`): »Die Veranlassung des Versicherungsfalles durch Verübung einer strafbaren Handlung kann zwar auch durch andere Personen als der Versicherte (etwa Hinterbliebene), aber auch von diesem selbst erfolgen.«

Zu § 85 Abs 2 und § 87 ist nach der Norm (Justiz) nichts zur Auslegung dieser Sätze verzeichnet (§ 85: acht Rechtssätze zum Anfall; § 87: null Treffer); VwGH und VfGH sind nicht abgefragt.

## Annahmen und Lesarten

* Die Frist des § 86 Abs 4 (zwei Jahre) wird wie in `ASVG.Pensionsanfall86` mit und ohne Verschiebung an einem freien Tag gerechnet; dazwischen ist offen.
* Das Jahr ohne Nachrichten (§ 87 Abs 1 und 2) beginnt mit dem Tag der letzten Nachricht; länger als ein Jahr ist der Aufenthalt erst nach dem Jahrestag unbekannt.
* Der wahrscheinliche Todestag (§ 87 Abs 2) ist eine Eingabe; steht keiner fest, gibt das Modell keinen Tag an.
* Kann wegen Tod oder Abwesenheit kein Strafurteil gefällt werden (§ 88 Abs 3), entfällt nur das Urteil; ob die Freiheitsstrafe ein Jahr überstiegen hätte, ist eine Wertung.
* Die Höchstdauer und die Höhe der Angehörigenleistung werden nur für die Hälfte des Krankengeldes und den Deckel zu Lebzeiten gerechnet.

Keine Rechtsauskunft. Siehe README.

## Nicht modelliert

* @nicht-modelliert 10008147/p85/abs1: Der Anspruch entsteht mit den Voraussetzungen der anderen Teile; gerechnet werden sie dort.
* @nicht-modelliert 10008147/p86/abs3/z1/satz6: Der Antrag nach einem Elternteil wirkt für beide und wahrt damit auch die Antragsfrist: Wer die Frist des anderen Anspruchs prüft, setzt denselben Antragstag ein.
* @nicht-modelliert 10008147/p86/abs4/satz3: Dieselbe Wirkung für Waisenrenten der Unfallversicherung: derselbe Antragstag für beide Elternteile.
* @nicht-modelliert 10008147/p88/abs2/litb/satz2: Vorbehalt für die Hinterbliebenen nach dem Tod; er schließt nichts aus. Wer selbst veranlasst hat, fällt nach Abs 1 Z 2 für sich.
-/

-- Modultabelle: §§ 85 bis 88 ASVG (Anfall, Verschollenheit, Verwirkung), OGH RS0134528, RS0113910, RS0118069 | `asvg_verwirkung_strafmass`, `asvg_uv_anfall_zwei_jahre`

set_option autoImplicit false

namespace AustrianLawLean.ASVG.Verwirkung88

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Entstehen und Anfall (§§ 85, 86) -/

/-- § 86 Abs 1: Die Leistung fällt mit dem Entstehen des Anspruchs an (`entstanden`, Eingabe), außer eine andere Bestimmung nennt einen Tag.
    @key 10008147/p86/abs1 -/
def anfallAllgemein (entstanden : Datum) (andereBestimmung : Option Datum) : Datum := andereBestimmung.getD entstanden

/-- § 85 Abs 2: Steht die verspätete Übermittlung der Dienstleistungsschecks dem Anspruch auf Krankenversicherung entgegen? `leistungsmonat` und
    `uebermittlungsmonat` sind fortlaufende Monatszahlen.
    @key 10008147/p85/abs2 -/
def scheckHindert (leistungsmonat uebermittlungsmonat : Nat) (schwerwiegendeGruende : Wertung) : Wertung :=
  if uebermittlungsmonat ≤ leistungsmonat + 1 then nein else nicht schwerwiegendeGruende

/-- § 86 Abs 2: Hinterbliebenenrenten der Unfallversicherung nach dem Tod eines Versehrtenrentners: ab dem Folgetag des Todes.
    @key 10008147/p86/abs2 -/
def hinterbliebenenNachRentner (tod : Datum) : Datum := tod.plusTage 1

/-- § 86 Abs 4 Satz 1: War die Einleitung (Antrag oder von Amts wegen) innerhalb von zwei Jahren nach dem Versicherungsfall? -/
def innerhalbZweiJahren (versicherungsfall einleitung : Datum) : Wertung :=
  rechtzeitigMitOderOhneVerschiebung (versicherungsfall.plusJahre 2) einleitung

/-- § 86 Abs 4: Anfall einer Leistung der Unfallversicherung. `entstanden` ist der Anfall nach Abs 1, `einleitung` Antrag oder Verfahrensbeginn,
    `unfallmeldung` das Einlangen beim Träger; Satz 2 hilft nur, wenn zum späteren Zeitpunkt noch ein Rentenanspruch besteht (RS0118069). Er lässt das Einlangen der Meldung als Tag der
    Einleitung gelten: Die Leistung fällt dann mit diesem Tag an, frühestens mit `entstanden`, nicht rückwirkend ab dem Unfall (so auch
    OGH 10ObS69/09h).
    `none`, wenn die Rechtzeitigkeit oder der Rentenanspruch offen ist.
    @key 10008147/p86/abs4/satz1
    @key 10008147/p86/abs4/satz2 -/
def unfallAnfall (versicherungsfall entstanden einleitung : Datum) (unfallmeldung : Option Datum) (nochRentenanspruch : Wertung) :
    Option Datum :=
  match innerhalbZweiJahren versicherungsfall einleitung with
  | ja => some entstanden
  | offen => none
  | nein =>
    match unfallmeldung with
    | none => some einleitung
    | some m =>
      match innerhalbZweiJahren versicherungsfall m, nochRentenanspruch with
      | ja, ja => some (if m.lt entstanden then entstanden else m)
      | ja, offen => none
      | offen, _ => none
      | _, _ => some einleitung

/-- § 86 Abs 5: Entfällt die Wartezeit nach § 235 Abs 3 lit c, fällt die Leistung frühestens mit dem Tag der Entlassung an.
    @key 10008147/p86/abs5 -/
def anfallNachWehrdienst (wartezeitEntfaellt : Bool) (regulaer entlassung : Datum) : Datum :=
  if wartezeitEntfaellt && Datum.lt regulaer entlassung then entlassung else regulaer

/-- § 86 Abs 6: Nach der Entziehung des Rehabilitationsgelds wegen dauernder Invalidität fällt die Leistung ohne Antrag mit dem Tag nach der
    Wirksamkeit an; die Tätigkeit muss aufgegeben oder karenziert sein (Abs 3 Z 2 Satz 3, `ASVG.Pensionsanfall86`), sonst `none`.
    @key 10008147/p86/abs6 -/
def anfallNachEntziehung (entziehungWirksam : Datum) (aufgegeben : Bool) (pflegegeldStufe : Nat) : Option Datum :=
  if Pensionsanfall86.taetigkeitAufgegebenGenug aufgegeben pflegegeldStufe then some (entziehungWirksam.plusTage 1) else none

/-! ## Verschollenheit (§ 87) -/

/-- § 87 Abs 1: Ist die Person am Tag `tag` verschollen? Letzte Nachricht über Leben oder Tod am `letzteNachricht`, ernstliche Zweifel am
    Fortleben und ein zweifelsfreier Tod als Eingaben.
    @key 10008147/p87/abs1/satz2
    @key 10008147/p87/abs1/satz3 -/
def verschollen (letzteNachricht tag : Datum) (ernstlicheZweifel todUnzweifelhaft : Wertung) : Wertung :=
  if Datum.le tag (letzteNachricht.plusJahre 1) then nein else und ernstlicheZweifel (nicht todUnzweifelhaft)

/-- § 87 Abs 1 Satz 1: Die Verschollenheit steht dem Tod gleich.
    @key 10008147/p87/abs1/satz1 -/
def alsTotZuBehandeln (gestorben : Bool) (verschollenheit : Wertung) : Wertung := oder (ofBool gestorben) verschollenheit

/-- § 87 Abs 2 und 3: Der Todestag: der wahrscheinlich nicht überlebte Tag, spätestens der erste Tag nach dem Jahr ohne Nachrichten; ein früherer
    Zeitpunkt aus dem Todeserklärungsverfahren geht vor.
    @key 10008147/p87/abs2
    @key 10008147/p87/abs3 -/
def todestag (wahrscheinlich : Option Datum) (letzteNachricht : Datum) (gerichtlich : Option Datum) : Option Datum :=
  match wahrscheinlich with
  | none => none
  | some w =>
    let grenze := (letzteNachricht.plusJahre 1).plusTage 1
    let abs2 := if Datum.lt grenze w then grenze else w
    match gerichtlich with
    | none => some abs2
    | some g => some (if Datum.lt g abs2 then g else abs2)

/-! ## Verwirkung (§ 88) -/

/-- Art der Leistung aus dem Versicherungsfall. -/
inductive Art where
  | geld
  | sach
  deriving DecidableEq, Repr

/-- Das Strafurteil zur Tat (§ 88 Abs 1 Z 2, Abs 3). `unmoeglich`: wegen Tod, Abwesenheit oder eines anderen in der Person liegenden Grundes kein
    Urteil; `haetteUeberEinJahr` sagt, ob die Strafe ein Jahr überstiegen hätte. -/
inductive Urteil where
  | rechtskraeftig (monateFreiheitsstrafe : Nat)
  | unmoeglich (haetteUeberEinJahr : Wertung)
  | keines
  deriving DecidableEq, Repr

/-- § 88 Abs 1 Z 2, Abs 3: Reicht das Urteil (mehr als ein Jahr Freiheitsstrafe)?
    @key 10008147/p88/abs3 -/
def strafeReicht : Urteil → Wertung
  | .rechtskraeftig m => ofBool (decide (12 < m))
  | .unmoeglich w => w
  | .keines => nein

/-- § 88 Abs 1 Z 1: vorsätzliche Selbstbeschädigung des Versicherten.
    @key 10008147/p88/abs1/z1 -/
def selbstbeschaedigt (istVersicherter : Bool) (vorsaetzlich : Wertung) : Wertung := und (ofBool istVersicherter) vorsaetzlich

/-- § 88 Abs 1 Z 2: Versicherungsfall durch eine vorsätzliche gerichtlich strafbare Handlung veranlasst (adäquat, RS0083744), im
    zurechnungsfähigen Zustand (RS0134528), mit mehr als einjähriger Freiheitsstrafe.
    @key 10008147/p88/abs1/z2 -/
def straftatVerwirkt (vorsatzTat veranlasst zurechnungsunfaehig : Wertung) (urteil : Urteil) : Wertung :=
  und (und (und vorsatzTat veranlasst) (nicht zurechnungsunfaehig)) (strafeReicht urteil)

/-- § 88 Abs 1 und 1a: Besteht **kein** Anspruch auf die Leistung wegen Verwirkung? Nur Geldleistungen (auch Wiedereingliederungsgeld), Sachleistungen
    bleiben (RS0113910).
    @key 10008147/p88/abs1/satz1
    @key 10008147/p88/abs1a -/
def verwirkt (art : Art) (selbst straftat : Wertung) : Wertung :=
  match art with
  | .sach => nein
  | .geld => oder selbst straftat

/-- § 88 Abs 2 Satz 1: Gebühren den Angehörigen Leistungen? Im Inland wohnend, bedürftig, Unterhalt mangels anderer Versorgung vorwiegend
    vom Versicherten bestritten, keine festgestellte Beteiligung (bei Z 2 nur durch rechtskräftiges Strafurteil).
    @key 10008147/p88/abs2/satz1 -/
def angehoerigeBeguenstigt (imInland : Bool) (beduerftig vorwiegendUnterhalten : Wertung) (beteiligungFestgestellt : Bool) : Wertung :=
  und (und (ofBool imInland) beduerftig) (und vorwiegendUnterhalten (ofBool (!beteiligungFestgestellt)))

/-- § 88 Abs 2 lit a: aus der Krankenversicherung die Hälfte des Kranken- oder Rehabilitationsgelds (Cent).
    @key 10008147/p88/abs2/lita -/
def haelfteKrankengeld (krankengeld : Nat) : Rat := (krankengeld : Rat) / 2

/-- § 88 Abs 2 lit b Satz 1: Die Hinterbliebenenrente zu Lebzeiten des Versehrten darf die verwirkte Leistung der Höhe nach nicht übersteigen.
    Dass der Tod als Folge eines Arbeitsunfalles angenommen wird, ist in der Eingabe der Hinterbliebenenrente enthalten.
    @key 10008147/p88/abs2/litb/satz1 -/
def renteZuLebzeiten (verwirkungLaeuft : Bool) (hinterbliebenenrente verwirkt : Nat) : Nat :=
  if verwirkungLaeuft then min hinterbliebenenrente verwirkt else 0

/-! ## Beispiele -/

/-- Dienstleistungsscheck: Jänner-Schecks (Monat 1) bis Ende Februar rechtzeitig, März zu spät, außer mit schwerwiegenden Gründen. -/
theorem asvg_scheck_frist :
    scheckHindert 1 2 nein = nein ∧ scheckHindert 1 3 nein = ja ∧ scheckHindert 1 3 ja = nein ∧ scheckHindert 1 3 offen = offen := by
  decide

theorem asvg_anfall_grundsatz :
    anfallAllgemein ⟨2027, 3, 4⟩ none = ⟨2027, 3, 4⟩ ∧ anfallAllgemein ⟨2027, 3, 4⟩ (some ⟨2027, 4, 1⟩) = ⟨2027, 4, 1⟩ ∧
    hinterbliebenenNachRentner ⟨2027, 2, 28⟩ = ⟨2027, 3, 1⟩ := by decide +kernel

/-- § 86 Abs 4: Unfall am 3. Mai 2027: Antrag am 3. Mai 2029 rechtzeitig, einen Tag später fällt die Leistung erst mit dem Antrag an; eine Meldung
    innerhalb der zwei Jahre hilft, wenn noch ein Rentenanspruch besteht; eine erst spät eingelangte Meldung wirkt ab ihrem Einlangen. -/
theorem asvg_uv_anfall_zwei_jahre :
    unfallAnfall ⟨2027, 5, 3⟩ ⟨2027, 6, 1⟩ ⟨2029, 5, 3⟩ none ja = some ⟨2027, 6, 1⟩ ∧
    unfallAnfall ⟨2027, 5, 3⟩ ⟨2027, 6, 1⟩ ⟨2029, 5, 4⟩ none ja = some ⟨2029, 5, 4⟩ ∧
    unfallAnfall ⟨2027, 5, 3⟩ ⟨2027, 6, 1⟩ ⟨2029, 5, 4⟩ (some ⟨2027, 5, 10⟩) ja = some ⟨2027, 6, 1⟩ ∧
    unfallAnfall ⟨2027, 5, 3⟩ ⟨2027, 6, 1⟩ ⟨2029, 5, 4⟩ (some ⟨2027, 5, 10⟩) nein = some ⟨2029, 5, 4⟩ ∧
    unfallAnfall ⟨2027, 5, 3⟩ ⟨2027, 6, 1⟩ ⟨2029, 5, 4⟩ (some ⟨2027, 5, 10⟩) offen = none ∧
    unfallAnfall ⟨2027, 5, 3⟩ ⟨2027, 6, 1⟩ ⟨2029, 6, 1⟩ (some ⟨2029, 5, 20⟩) ja = some ⟨2029, 6, 1⟩ ∧
    unfallAnfall ⟨2027, 5, 3⟩ ⟨2027, 6, 1⟩ ⟨2029, 6, 1⟩ (some ⟨2028, 2, 10⟩) ja = some ⟨2028, 2, 10⟩ := by decide +kernel

theorem asvg_wehrdienst_und_entziehung :
    anfallNachWehrdienst true ⟨2027, 1, 1⟩ ⟨2027, 3, 1⟩ = ⟨2027, 3, 1⟩ ∧ anfallNachWehrdienst true ⟨2027, 4, 1⟩ ⟨2027, 3, 1⟩ = ⟨2027, 4, 1⟩ ∧
    anfallNachWehrdienst false ⟨2027, 1, 1⟩ ⟨2027, 3, 1⟩ = ⟨2027, 1, 1⟩ ∧
    anfallNachEntziehung ⟨2027, 3, 31⟩ true 0 = some ⟨2027, 4, 1⟩ ∧ anfallNachEntziehung ⟨2027, 3, 31⟩ false 2 = none ∧
    anfallNachEntziehung ⟨2027, 3, 31⟩ false 3 = some ⟨2027, 4, 1⟩ := by decide +kernel

/-- Letzte Nachricht am 10. März 2025: am 10. März 2026 noch nicht verschollen, am 11. März schon (bei Zweifeln); ein zweifelsfreier Tod schließt es aus. -/
theorem asvg_verschollen :
    verschollen ⟨2025, 3, 10⟩ ⟨2026, 3, 10⟩ ja nein = nein ∧ verschollen ⟨2025, 3, 10⟩ ⟨2026, 3, 11⟩ ja nein = ja ∧
    verschollen ⟨2025, 3, 10⟩ ⟨2026, 3, 11⟩ ja ja = nein ∧ verschollen ⟨2025, 3, 10⟩ ⟨2026, 3, 11⟩ offen nein = offen ∧
    alsTotZuBehandeln false ja = ja ∧ alsTotZuBehandeln true nein = ja ∧ alsTotZuBehandeln false offen = offen := by decide +kernel

theorem asvg_todestag :
    todestag (some ⟨2025, 4, 1⟩) ⟨2025, 3, 10⟩ none = some ⟨2025, 4, 1⟩ ∧
    todestag (some ⟨2027, 1, 1⟩) ⟨2025, 3, 10⟩ none = some ⟨2026, 3, 11⟩ ∧
    todestag (some ⟨2025, 4, 1⟩) ⟨2025, 3, 10⟩ (some ⟨2025, 3, 20⟩) = some ⟨2025, 3, 20⟩ ∧
    todestag (some ⟨2025, 4, 1⟩) ⟨2025, 3, 10⟩ (some ⟨2025, 5, 1⟩) = some ⟨2025, 4, 1⟩ ∧
    todestag none ⟨2025, 3, 10⟩ none = none := by decide +kernel

/-- § 88 Abs 1 Z 2: Genau ein Jahr reicht nicht, dreizehn Monate schon; Zurechnungsunfähigkeit schließt die Verwirkung aus (RS0134528). -/
theorem asvg_verwirkung_strafmass :
    straftatVerwirkt ja ja nein (.rechtskraeftig 12) = nein ∧ straftatVerwirkt ja ja nein (.rechtskraeftig 13) = ja ∧
    straftatVerwirkt ja ja ja (.rechtskraeftig 24) = nein ∧ straftatVerwirkt ja ja nein .keines = nein ∧
    straftatVerwirkt ja ja nein (.unmoeglich offen) = offen ∧ straftatVerwirkt ja ja nein (.unmoeglich ja) = ja := by decide

theorem asvg_verwirkung_nur_geld :
    verwirkt .geld (selbstbeschaedigt true ja) nein = ja ∧ verwirkt .sach (selbstbeschaedigt true ja) ja = nein ∧
    verwirkt .geld (selbstbeschaedigt false ja) nein = nein ∧ verwirkt .geld nein offen = offen := by decide

theorem asvg_angehoerige_bei_verwirkung :
    angehoerigeBeguenstigt true ja ja false = ja ∧ angehoerigeBeguenstigt false ja ja false = nein ∧
    angehoerigeBeguenstigt true ja ja true = nein ∧ angehoerigeBeguenstigt true offen ja false = offen ∧
    haelfteKrankengeld 4001 = 4001 / 2 ∧ renteZuLebzeiten true 90000 60000 = 60000 ∧ renteZuLebzeiten false 80000 50000 = 0 ∧ renteZuLebzeiten true 40000 60000 = 40000 := by
  refine ⟨by decide, by decide, by decide, by decide, rfl, by decide, by decide⟩

/-- § 88 Abs 1 Z 2: Ohne Veranlassung keine Verwirkung, auch bei Vorsatztat und langer Strafe. -/
theorem asvg_verwirkung_ohne_veranlassung : straftatVerwirkt ja nein nein (.rechtskraeftig 13) = nein := by decide

end AustrianLawLean.ASVG.Verwirkung88
