import AustrianLawLean.Grundlagen.Wertung

/-!
# Erhaltung, Zinsbefreiung und Rückstellung beim Bestandvertrag (§§ 1096, 1109 ABGB)

Fassung: RIS, geltende Fassung vom 25. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 1096 (`NOR12018825`), § 1109 (`NOR12018838`), § 1431 (`NOR12019177`), § 1432 (`NOR12019178`) (diese beiden Fassung vom 29. Dezember 2026).

Zitate:
* **§ 1096 Abs 1 ABGB:** „Vermieter und Verpächter sind verpflichtet, das Bestandstück auf eigene Kosten in brauchbarem Stande zu übergeben und zu erhalten und die Bestandinhaber in dem bedungenen Gebrauche oder Genusse nicht zu stören. Ist das Bestandstück bei der Übergabe derart mangelhaft oder wird es während der Bestandzeit ohne Schuld des Bestandnehmers derart mangelhaft, daß es zu dem bedungenen Gebrauche nicht taugt, so ist der Bestandnehmer für die Dauer und in dem Maße der Unbrauchbarkeit von der Entrichtung des Zinses befreit. Auf diese Befreiung kann bei der Miete unbeweglicher Sachen im voraus nicht verzichtet werden.“
* **§ 1096 Abs 2 ABGB:** „Der Pächter hat die gewöhnlichen Ausbesserungen der Wirtschaftsgebäude nur insoweit selbst zu tragen, als sie mit den Materialien des Gutes und den Diensten, die er nach der Beschaffenheit des Gutes zu fordern berechtigt ist, bestritten werden können.“
* **§ 1109 ABGB:** „Nach geendigtem Bestandvertrage muß der Bestandnehmer die Sache dem etwa errichteten Inventarium gemäß oder doch in dem Zustand, in welchem er sie übernommen hat, gepachtete Grundstücke aber mit Rücksicht auf die Jahreszeit, in welcher der Pacht geendigt worden ist, in gewöhnlicher wirtschaftlicher Kultur zurückstellen. Weder ein Zurückbehaltungsrecht oder die Einwendung der Kompensation noch selbst des früheren Eigentumsrechtes kann ihn vor der Zurückstellung schützen.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Verhältnis zum MRG

Im Vollanwendungsbereich des MRG regelt § 3 MRG die Erhaltung vollständig; § 1096 Abs 1 Satz 1 gilt dafür nicht daneben, die Zinsbefreiung nach Satz 2 aber schon (RS0124632). § 8 MRG betrifft die Pflichten des Mieters (Duldung und Erhaltung des Mietgegenstands). Beide MRG-Vorschriften sind hier nicht gerechnet; die Klauselfolgen für Mietverträge prüft `MRG.Mietvertrag`.

## Rechtsprechung

Abfrage am 25. 12. 2026, Justiz: `ris.py judikatur "ABGB § 1096"` (341 Treffer, die ersten 20 gelistet) und `"ABGB § 1109"` (72 Treffer, die ersten 20 gelistet); Suchworte ‚Zinsminderung Kenntnis Vorbehalt‘ (1 Treffer), ‚§ 1096 Verzicht Zinsminderung Kenntnis‘ (2 Treffer). Nicht abgefragt: die übrigen Treffer, VwGH und VfGH.
* **§ 1096, OGH RS0021233:** »Außerhalb zwingender Normen der Mietrechtsgesetzgebung ist die Pflicht des Bestandgebers zur laufenden Instandhaltung abdingbar und auf den Bestandnehmer überwälzbar.«
* **§ 1096, OGH RS0126571:** Eine generelle Überwälzung der Erhaltungspflicht auf den Mieter in Geschäftsbedingungen oder Vertragsformblättern ohne Äquivalent ist gröblich benachteiligend und nichtig. Die Entscheidung 8 Ob 6/24a (2024, mit Hinweis auf 9 Ob 4/23p) verlangt auch für eine teilweise Überwälzung eine sachliche Rechtfertigung.
* **§ 1096, OGH RS0124632** (Verhältnis zu § 3 MRG), **RS0107866** (Befreiung vom Beginn der Unbrauchbarkeit bis zur Behebung, auch wenn der Bestandnehmer selbst behebt), **RS0021457** (Wahl zwischen Zuhaltung, Rücktritt nach § 1117 und Zinsbefreiung).
* **§ 1096 und § 1097, OGH RS0126618:** »Die Mietzinsminderung nach § 1096 ABGB setzt eine Anzeige iSd § 1097 ABGB voraus.«
* **OGH RS0134684:** »Die zu RS0126618 vertretene Auffassung, die Mietzinsminderung nach § 1096 ABGB setze eine Anzeige im Sinne des § 1097 ABGB voraus, kann für den Fall unverschuldeter Unkenntnis von Mängeln des Bestandobjekts nicht aufrecht erhalten werden.«
* **OGH RS0020583:** Die Anzeigepflicht sei »gegenstandslos«, wenn der Bestandgeber, »auf welche Weise immer«, ohnehin davon erfahren hat.
* **§ 1096, OGH RS0021408:** »Ausgeschlossen ist eine Zinsbefreiung beziehungsweise Zinsminderung nur, wenn der Bestandnehmer die Umstände, die seinen Gebrauch behindern, akzeptiert.« Nach 6 Ob 60/25d kann eine vorbehaltlose Zahlung in Kenntnis des Mangels ein schlüssiger Verzicht nach § 863 ABGB sein; das Modell führt die Hinnahme als Eingabe.
* **§ 1109, OGH RS0110471** (Zurückbehaltungs- und Aufrechnungsverbot, wiederholt in § 1440 Satz 2), **RS0019909** (bei verzögerter Rückstellung ist der Zins weiter zu zahlen), **RS0020737** (dispositiv), **RS0020760** (keine Haftung für die gewöhnliche Abnutzung). RS0019909 und die Abnutzung sind nicht modelliert.

## Spannungen

Keine Spannung zwischen Wortlaut und Rechtsprechung, die sich aus den gelesenen Rechtssätzen belegen ließe. RS0021408 schließt die Befreiung bei Hinnahme aus; der Wortlaut nennt das nicht.

## Befunde

* **§ 1096 Abs 1: Außerhalb der Vollanwendung des MRG trägt der Vermieter die Erhaltung, wenn nichts anderes vereinbart ist; eine Überwälzung im Formblatt braucht eine sachliche Rechtfertigung (`ohne_abrede_vermieter`, `formblatt_ohne_rechtfertigung_unwirksam`, `individuell_vereinbart_wirksam`).**
* **§ 1096 Abs 1: Ist die Sache unbrauchbar und hat der Bestandnehmer den Mangel nicht verschuldet und nicht hingenommen, entfällt der Zins im Maß und für die Dauer der Unbrauchbarkeit, nie mehr als der Zins (`bei_uebergabe_ohne_verschulden_egal`, `eigene_schuld_keine_befreiung`, `hinnahme_keine_befreiung`, `befreiung_nie_ueber_zins`, `heizung_beispiel`).**
* **§ 1096 mit § 1097: Ohne Anzeige an den Vermieter gibt es keine Befreiung, außer der Vermieter weiß es schon oder der Mieter konnte den Mangel unverschuldet nicht kennen (`ohne_anzeige_keine_befreiung`, `ohne_anzeige_wenn_bekannt_oder_unverschuldet`).**
* **§ 1096 Abs 1 Satz 3: Im Voraus kann bei der Miete unbeweglicher Sachen nicht verzichtet werden (`vorausverzicht_wohnung_unwirksam`).**
* **§ 1096 Abs 2: Der Pächter trägt gewöhnliche Ausbesserungen der Wirtschaftsgebäude nur so weit, wie Material und Dienste des Gutes reichen (`paechter_nie_mehr_als_gutsmittel`).**
* **§ 1109: Zurückbehaltungsrecht, Aufrechnung und früheres Eigentum schützen nicht vor der Zurückstellung (`einwaende_schuetzen_nicht`, `zustand_beispiele`).**

## Rückforderung und verhinderte Wiederherstellung

* **§ 1431 ABGB:** „Wenn jemanden aus einem Irrthume, wäre es auch ein Rechtsirrthum, eine Sache oder eine Handlung geleistet worden, wozu er gegen den Leistenden kein Recht hat; so kann in der Regel im ersten Falle die Sache zurückgefordert, im zweyten aber ein dem verschafften Nutzen angemessener Lohn verlangt werden.“
* **§ 1432 ABGB (Auszug):** „als wenn jemand eine Zahlung leistet, von der er weiß, daß er sie nicht schuldig ist.“
* **OGH 8 Ob 526/90** (26. 2. 1991, `ECLI:AT:OGH0002:1991:0080OB00526.9.0226.000`, im Volltext gelesen): Überzahlten Zins kann der Mieter nach § 1431 zurückfordern, wenn er sich über Art oder Ausmaß der Minderung irrte; auch Zahlung unter Vorbehalt ist rückforderbar; nur die Zahlung des vollen Zinses in Kenntnis aller zinsmindernden Umstände schließt die Rückforderung aus. Ebenso RS0021337 (zum vorausbezahlten Zins).
* **RS0024625:** Ein Mieter, der die Wiederherstellung verhindert, hat keinen Anspruch auf Zinsminderung (`befreiungNachVerhinderung`).

**Annahmen:** (1) Unbrauchbarkeit, Verschulden, Hinnahme, Anzeige, Kenntnis des Vermieters, unverschuldete Unkenntnis und sachliche Rechtfertigung sind Wertungen. (2) Das Maß der Unbrauchbarkeit ist eine Eingabe in Prozent, die Dauer in Tagen; der Zins wird nach Tagen des Monats geteilt und auf ganze Cent abgerundet. (3) Bei Vereinbarung im Einzelnen wird die Überwälzung als wirksam behandelt (RS0021233); andere Grenzen (§ 879 Abs 1) sind nicht geprüft.

## Nicht modelliert

* § 3 und § 8 MRG (`MRG.Erhaltung`), der Vertragsrücktritt nach § 1117 (`ABGB.BestandAufhebung`), Schadenersatz bei Verschulden; RS0119040: Das Minderungsrecht verdrängt das allgemeine Zurückbehaltungsrecht (§ 1052), im Modell nicht gerechnet.
* §§ 1431, 1432: Verjährung der Rückforderung, verjährte oder formlose Schulden, Irrtum in anderen Fällen als beim Mietzins.
* § 1109: Inventar im Einzelfall, Abnützung, das Benützungsentgelt bei verzögerter Rückstellung, abweichende Vereinbarungen (RS0020737).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1096, 1109, 1431, 1432 ABGB (Erhaltung, Zinsbefreiung, Rückforderung, Zurückstellung), OGH RS0021233, RS0126571, RS0021408, RS0024625, RS0021337 | `formblatt_ohne_rechtfertigung_unwirksam`, `verhinderung_nimmt_minderung`, `vorbehalt_wahrt_rueckforderung`, `befreiung_nie_ueber_zins`, `vorausverzicht_wohnung_unwirksam`, `einwaende_schuetzen_nicht`

namespace AustrianLawLean.ABGB.BestandErhaltungZinsbefreiung

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Erhaltungspflicht (§ 1096 Abs 1 Satz 1) -/

/-- Wen trifft die laufende Erhaltung? -/
inductive Erhaltung where
  /-- Den Vermieter oder Verpächter nach § 1096 Abs 1 Satz 1. -/
  | vermieter
  /-- Die Vereinbarung wälzt sie auf den Bestandnehmer über. -/
  | bestandnehmer
  /-- Vollanwendung des MRG: § 3 MRG regelt die Erhaltung, nicht § 1096 Abs 1 Satz 1 (RS0124632). -/
  | mrgParagraph3
  /-- Hängt an der offenen sachlichen Rechtfertigung. -/
  | offen
  deriving DecidableEq, Repr

/-- § 1096 Abs 1 Satz 1: Wer trägt die Erhaltung? `ueberwaelzt`: die Vereinbarung legt sie dem Bestandnehmer auf;
    `imFormblatt`: in Geschäftsbedingungen oder Vertragsformblatt.
    * @key 10001622/p1096/abs1/satz1 -/
def erhaltung (vollanwendungMrg ueberwaelzt imFormblatt : Bool) (sachlichGerechtfertigt : Wertung) : Erhaltung :=
  if vollanwendungMrg then .mrgParagraph3
  else if !ueberwaelzt then .vermieter
  else if !imFormblatt then .bestandnehmer
  else
    match sachlichGerechtfertigt with
    | .ja => .bestandnehmer
    | .nein => .vermieter
    | .offen => .offen

/-- **Befund:** Ohne Abrede trägt der Vermieter die Erhaltung. -/
theorem ohne_abrede_vermieter (f : Bool) (w : Wertung) : erhaltung false false f w = .vermieter := by
  simp [erhaltung]

/-- **Befund (RS0126571):** Eine Überwälzung im Formblatt ohne sachliche Rechtfertigung wirkt nicht. -/
theorem formblatt_ohne_rechtfertigung_unwirksam :
    erhaltung false true true .nein = .vermieter ∧ erhaltung false true true .offen = .offen := by decide

/-- **Befund (RS0021233):** Im Einzelnen vereinbart trägt der Bestandnehmer; in der Vollanwendung des MRG gilt § 3 MRG. -/
theorem individuell_vereinbart_wirksam (w : Wertung) :
    erhaltung false true false w = .bestandnehmer ∧ erhaltung true true false w = .mrgParagraph3 := by
  simp [erhaltung]

/-! ## Zinsbefreiung (§ 1096 Abs 1 Satz 2) -/

/-- § 1096 Abs 1 Satz 2: Ist der Bestandnehmer dem Grunde nach befreit? Die Sache taugt nicht zum bedungenen Gebrauch; wird
    sie erst während der Bestandzeit mangelhaft, ohne Schuld des Bestandnehmers; nicht, wenn er die Umstände hinnimmt
    (RS0021408). Bei Mangel schon bei Übergabe kommt es nach dem Wortlaut auf die Schuld nicht an. Die Anzeige nach § 1097
    ist nach RS0126618 Voraussetzung (`angezeigt`); sie ist gegenstandslos, wenn der Bestandgeber den Mangel ohnehin kennt
    (RS0020583, `vermieterKennt`), und entfällt bei unverschuldeter Unkenntnis des Bestandnehmers (RS0134684,
    `unverschuldeteUnkenntnis`).
    * @key 10001622/p1096/abs1/satz2 -/
def befreitDemGrunde (schonBeiUebergabe : Bool)
    (unbrauchbar ohneSchuld hingenommen angezeigt vermieterKennt unverschuldeteUnkenntnis : Wertung) : Wertung :=
  (unbrauchbar.und (((Wertung.ofBool schonBeiUebergabe).oder ohneSchuld).und hingenommen.nicht)).und
    (angezeigt.oder (vermieterKennt.oder unverschuldeteUnkenntnis))

/-- **Befund:** War der Mangel schon bei der Übergabe da, kommt es auf die Schuld nicht an. -/
theorem bei_uebergabe_ohne_verschulden_egal : befreitDemGrunde true .ja .nein .nein .ja .nein .nein = .ja := by decide

/-- **Befund:** Entsteht der Mangel durch eigene Schuld während der Bestandzeit, gibt es keine Befreiung. -/
theorem eigene_schuld_keine_befreiung : befreitDemGrunde false .ja .nein .nein .ja .nein .nein = .nein := by decide

/-- **Befund (RS0021408):** Nimmt der Bestandnehmer die Umstände hin, gibt es keine Befreiung. -/
theorem hinnahme_keine_befreiung (b : Bool) : befreitDemGrunde b .ja .ja .ja .ja .nein .nein = .nein := by cases b <;> decide

/-- **Befund (RS0126618):** Ohne Anzeige, ohne Kenntnis des Vermieters und ohne unverschuldete Unkenntnis keine Befreiung;
    mit Anzeige schon. -/
theorem ohne_anzeige_keine_befreiung :
    befreitDemGrunde false .ja .ja .nein .nein .nein .nein = .nein ∧
    befreitDemGrunde false .ja .ja .nein .ja .nein .nein = .ja ∧
    befreitDemGrunde false .ja .ja .nein .offen .nein .nein = .offen := by decide

/-- **Befund (RS0020583, RS0134684):** Ohne Anzeige genügt es, dass der Vermieter den Mangel kennt oder der Mieter ihn
    unverschuldet nicht kannte. -/
theorem ohne_anzeige_wenn_bekannt_oder_unverschuldet :
    befreitDemGrunde false .ja .ja .nein .nein .ja .nein = .ja ∧
    befreitDemGrunde false .ja .ja .nein .nein .nein .ja = .ja := by decide

/-- § 1096 Abs 1 Satz 2: Höhe der Befreiung in Cent: Monatszins mal Maß (Prozent, höchstens 100) mal Tage (höchstens die
    Tage des Monats) durch 100 und Tage des Monats. Gilt, wenn der Bestandnehmer dem Grunde nach befreit ist. -/
def befreiungCent (monatszinsCent prozent tageUnbrauchbar tageImMonat : Nat) : Nat :=
  monatszinsCent * min prozent 100 * min tageUnbrauchbar tageImMonat / (100 * tageImMonat)

/-- **Befund:** Die Befreiung übersteigt nie den Monatszins. -/
theorem befreiung_nie_ueber_zins (z p t m : Nat) : befreiungCent z p t m ≤ z := by
  unfold befreiungCent
  apply Nat.div_le_of_le_mul
  have h1 : min p 100 ≤ 100 := Nat.min_le_right _ _
  have h2 : min t m ≤ m := Nat.min_le_right _ _
  calc z * min p 100 * min t m ≤ z * 100 * m := Nat.mul_le_mul (Nat.mul_le_mul_left _ h1) h2
    _ = 100 * m * z := by rw [Nat.mul_assoc, Nat.mul_comm]

/-- **Befund (Beispiel):** Heizungsausfall: 900 Euro Monatszins, Gebrauch zu 40 % beeinträchtigt, 10 von 30 Tagen: 120 Euro;
    ganz unbrauchbar den ganzen Monat: 900 Euro. -/
theorem heizung_beispiel :
    befreiungCent 90000 40 10 30 = 12000 ∧ befreiungCent 90000 100 31 31 = 90000 ∧
    befreiungCent 90000 150 40 30 = 90000 ∧ befreiungCent 90000 40 0 30 = 0 := by decide

/-! ## Vorausverzicht (§ 1096 Abs 1 Satz 3) -/

/-- § 1096 Abs 1 Satz 3: Wirkt ein Verzicht auf die Befreiung? Nein bei Verzicht im Voraus auf die Miete unbeweglicher
    Sachen; sonst sagt der Satz nichts (`offen`).
    * @key 10001622/p1096/abs1/satz3 -/
def verzichtWirksam (miete unbeweglich imVoraus : Bool) : Wertung :=
  if miete && unbeweglich && imVoraus then .nein else .offen

/-- **Befund:** Der Vorausverzicht in einem Wohnungsmietvertrag ist unwirksam; für bewegliche Sachen, die Pacht und den
    nachträglichen Verzicht sagt der Satz nichts. -/
theorem vorausverzicht_wohnung_unwirksam :
    verzichtWirksam true true true = .nein ∧ verzichtWirksam true false true = .offen ∧
    verzichtWirksam false true true = .offen ∧ verzichtWirksam true true false = .offen := by decide

/-! ## Verhinderte Wiederherstellung und Rückforderung (RS0024625, §§ 1431, 1432) -/

/-- RS0024625: Verhindert der Mieter die Wiederherstellung (etwa durch dauernd verweigerten Zutritt für Handwerker), hat er
    keinen Anspruch auf Minderung. `befreit`: das Ergebnis dem Grunde nach. -/
def befreiungNachVerhinderung (befreit verhindert : Wertung) : Wertung := befreit.und verhindert.nicht

/-- **Befund (RS0024625):** Wer die Wiederherstellung verhindert, mindert nicht; ohne Verhinderung bleibt es beim Grund. -/
theorem verhinderung_nimmt_minderung (w : Wertung) :
    befreiungNachVerhinderung w .ja = .nein ∧ befreiungNachVerhinderung w .nein = w := by cases w <;> decide

/-- §§ 1431, 1432 ABGB mit 8 Ob 526/90: Kann der Mieter den zu viel bezahlten Zins zurückfordern? `vorbehalt`: unter
    Vorbehalt bezahlt; `kenntnis`: er wusste, dass er ihn nicht schuldet (alle zinsmindernden Umstände). Setzt voraus, dass
    die Minderung besteht.
    * @key 10001622/p1431/t1
    * @key 10001622/p1432/t1 -/
def zinsRueckforderbar (vorbehalt kenntnis : Wertung) : Wertung := vorbehalt.oder kenntnis.nicht

/-- **Befund:** Unter Vorbehalt immer rückforderbar; ohne Vorbehalt nur, wenn die Kenntnis fehlt; bei voller Kenntnis nicht. -/
theorem vorbehalt_wahrt_rueckforderung :
    (∀ k, zinsRueckforderbar .ja k = .ja) ∧ zinsRueckforderbar .nein .ja = .nein ∧
    zinsRueckforderbar .nein .nein = .ja ∧ zinsRueckforderbar .offen .ja = .offen ∧ zinsRueckforderbar .nein .offen = .offen :=
  ⟨fun k => by cases k <;> decide, by decide, by decide, by decide, by decide⟩

/-! ## Pächter (§ 1096 Abs 2) -/

/-- § 1096 Abs 2: Was der Pächter von den gewöhnlichen Ausbesserungen der Wirtschaftsgebäude selbst trägt: höchstens,
    was sich mit Materialien des Gutes und den Diensten bestreiten lässt.
    * @key 10001622/p1096/abs2 -/
def paechterTraegtCent (kostenCent mitGutsmittelnBestreitbarCent : Nat) : Nat := min kostenCent mitGutsmittelnBestreitbarCent

/-- **Befund:** Der Pächter trägt nie mehr, als die Mittel des Gutes hergeben, und nie mehr als die Kosten. -/
theorem paechter_nie_mehr_als_gutsmittel (k g : Nat) : paechterTraegtCent k g ≤ g ∧ paechterTraegtCent k g ≤ k :=
  ⟨Nat.min_le_right _ _, Nat.min_le_left _ _⟩

/-! ## Zurückstellung (§ 1109) -/

/-- In welchem Zustand ist zurückzustellen? -/
inductive Rueckstellzustand where
  /-- Nach dem errichteten Inventarium. -/
  | nachInventar
  /-- Wie übernommen. -/
  | wieUebernommen
  /-- Gepachtetes Grundstück: in gewöhnlicher wirtschaftlicher Kultur nach der Jahreszeit. -/
  | wirtschaftlicheKultur
  deriving DecidableEq, Repr

/-- § 1109 Satz 1: Zustand bei der Zurückstellung.
    * @key 10001622/p1109/t1/satz1 -/
def zustand (gepachtetesGrundstueck inventarErrichtet : Bool) : Rueckstellzustand :=
  if gepachtetesGrundstueck then .wirtschaftlicheKultur
  else if inventarErrichtet then .nachInventar
  else .wieUebernommen

/-- Womit der Bestandnehmer die Zurückstellung abwehren will. -/
inductive Einwand where
  | zurueckbehaltung
  | aufrechnung
  | fruehereEigentum
  /-- Etwas anderes, das § 1109 nicht nennt. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- § 1109 Satz 2: Schützt der Einwand vor der Zurückstellung? Für andere Einwände sagt der Satz nichts (`offen`).
    * @key 10001622/p1109/t1/satz2 -/
def einwandSchuetzt : Einwand → Wertung
  | .zurueckbehaltung | .aufrechnung | .fruehereEigentum => .nein
  | .sonstiger => .offen

/-- **Befund:** Die drei genannten Einwände schützen nicht; zu anderen sagt § 1109 nichts. -/
theorem einwaende_schuetzen_nicht :
    einwandSchuetzt .zurueckbehaltung = .nein ∧ einwandSchuetzt .aufrechnung = .nein ∧
    einwandSchuetzt .fruehereEigentum = .nein ∧ einwandSchuetzt .sonstiger = .offen := by decide

/-- **Befund (Satz 1):** Die drei Zustände an Beispielen. -/
theorem zustand_beispiele :
    zustand false false = .wieUebernommen ∧ zustand false true = .nachInventar ∧ zustand true true = .wirtschaftlicheKultur := by
  decide

/-- **Befund:** Ist die Überwälzung im Formblatt sachlich gerechtfertigt, trägt der Bestandnehmer. -/
theorem formblatt_gerechtfertigt_wirksam : erhaltung false true true .ja = .bestandnehmer := by decide

end AustrianLawLean.ABGB.BestandErhaltungZinsbefreiung
