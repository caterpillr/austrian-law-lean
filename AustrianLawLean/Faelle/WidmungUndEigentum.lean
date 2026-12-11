import AustrianLawLean.StGG.Eigentum

/-!
# Fall 7.21: Widmung und Eigentum (fiktiver Fall)

**Dieser Fall ist erfunden.** Personen, Orte und Ereignisse sind nicht echt, und es gibt keine Aktenzahl und keine Entscheidung dazu. Er zeigt nur, wie `StGG.Eigentum` (Art 5 StGG, Art 1 des 1. ZP EMRK, Rechtssätze G86/2026 und G202/2020, Wortlaut-Beispiel B1653/99)
an einem Sachverhalt arbeitet: Einordnung als Beschränkung oder Enteignung, Prüfung, Entschädigung. Alle Wertungen unten sind **Annahmen des Falls**, keine Aussagen über die Rechtslage. **Das Raumordnungsrecht der Länder ist nicht modelliert**: Wie eine Gemeinde widmen darf, wann
eine Widmung zu entschädigen oder einzulösen ist, regelt Landesrecht (Anschluss: `Raumordnung/*`, nur als Verweis).

## Sachverhalt

Person A (eine natürliche Person) besitzt ein unbebautes Grundstück in einer Gemeinde und hat es als Bauland gekauft. Die Gemeinde widmet das Grundstück im Zuge einer Änderung des Flächenwidmungsplans in Grünland um (Annahme). A bleibt Eigentümerin; das Grundstück geht nicht über,
die Gemeinde zahlt nichts und erhält nichts (Annahme). Die Widmung hat als Folge, dass A auf dem Grundstück grundsätzlich nicht bauen darf. Ein Nachbargrundstück des Nachbarn B, gleich gelegen, bleibt Bauland (Annahme der Variante D).
Später braucht die Gemeinde einen Streifen von As Grundstück für eine Straße (Variante C).

Varianten: (A) Die Umwidmung mit offenen Wertungen und mit Annahmen; (B) die Gemeinde hat keine Interessenabwägung vorgenommen; (C) der Straßenstreifen wird A abgenommen; (D) nur A wird getroffen, nicht der Nachbar; (E) kein Gesetz.

Ist die Umwidmung eine Enteignung, ist sie zulässig, und muss A entschädigt werden?

## Was der Fall zeigt

* **Haupt: die Umwidmung ist eine Eigentumsbeschränkung (`haupt_beschraenkung`):** Eigentumsrecht unangetastet, keine Vermögensverschiebung, keine Wirkung wie eine Enteignung (Annahmen; so ordnet VfGH G202/2020 ein Betretungsverbot ein). Bei **offenen** Wertungen bleibt die Einordnung `offen` und die Prüfung offen (`haupt_offen`): nie „Beschränkung“, nie „zulässig“.
* **Öffentliches Interesse und Abwägung (`variante_a_gerechtfertigt`):** Sind Gesetz, öffentliches Interesse und alle Teile der Verhältnismäßigkeit bejaht, ist die Beschränkung gerechtfertigt; das öffentliche Interesse folgt nicht aus Art 5 StGG, sondern aus der Rechtsprechung (G86/2026, Rn 24). Das Ergebnis `gerechtfertigt` heißt **nur**: im Modell mit diesen Annahmen; ob eine
  bestimmte Umwidmung nach Landesrecht gültig ist, ist nicht modelliert.
* **Keine Interessenabwägung (`variante_b_ohne_abwaegung`):** V41/2013 verlangte bei einer Rückwidmung eine Interessenabwägung „auf Grund des Art5 StGG und des Art1 1. ZPEMRK“ (Oö Raumordnungsgesetz); fehlt die Abwägung, setzt das Modell die übrige Abwägung auf `nein`: die Beschränkung ist dann unverhältnismäßig und verletzt. Das ist eine **Lesart**
  (die Abwägung des Raumordnungsrechts ist nicht die Abwägung nach Eignung, Erforderlichkeit und Angemessenheit, die das Modell meint).
* **Der Straßenstreifen (`variante_c_enteignung`):** Die Abtretung von Grundflächen zu Verkehrsflächen ist nach VfGH B1653/99 (Wiener Bauordnung) eine Enteignung: im Modell Eigentumsrecht entzogen und Vermögensverschiebung. Zur **Entschädigung** sagt das Modell nichts (`nichtModelliert`): Der Rechtssatz G202/2020 betrifft
  Beschränkungen, nicht Enteignungen; die Höhe ist Landes- oder Bundesrecht.
* **Sonderopfer (`variante_d_sonderopfer`):** Wird nur A getroffen, nicht der gleich gelegene Nachbar, kann eine Entschädigung von Verfassungs wegen geboten sein (G202/2020: ein „sachlich nicht gerechtfertigtes ‚Sonderopfer‘“; der Rechtssatz nennt Planungsakte, die Eigentümer „in unterschiedlicher und unsachlicher Weise“ treffen). Das Modell sagt `kannGeboten`, nicht „geboten“.
  Ob die Ungleichbehandlung sachlich ist, ist die Wertung `sonderopfer` (hier `ja` angenommen).
* **Ohne Gesetz (`variante_e_ohne_gesetz`):** Fehlt jede gesetzliche Grundlage, ist der Eingriff verletzt, auch wenn das öffentliche Interesse und die Verhältnismäßigkeit offen sind.

## Verwendete Normen

RIS, 11. Dezember 2026, CC BY 4.0. Wortlaut und Rechtsprechung stehen in `StGG/Eigentum.lean` (Art 5 StGG `NOR12000061`, Art 1 des 1. ZP `NOR12016950`, § 0 der Konvention `NOR40233921`). Judikatur (dort zitiert): VfGH G86/2026, G202/2020 ua, B1653/99, V41/2013.

## Nicht modelliert

* Das Landesrecht der Raumordnung (Widmung, Rückwidmung, Einlösung, Vergütung, Befristung), der Rechtsschutz gegen den Flächenwidmungsplan, Gleichheitssatz und Vertrauensschutz (Art 2 StGG, Art 7 B-VG), die Höhe einer Entschädigung und die Frage,
  ob die Gemeinde zuständig war.
* Ob die Wertungen (Eigentumsrecht unangetastet, öffentliches Interesse, Abwägung, Sonderopfer) tatsächlich vorliegen: Annahmen des Falls.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.WidmungUndEigentum

open AustrianLawLean.StGG.Eigentum

/-- Die Umwidmung: Eigentumsrecht unangetastet, keine Vermögensverschiebung, keine Wirkung wie eine Enteignung (Annahmen). -/
def umwidmung : Massnahme :=
  { eigentumsrechtEntzogen := .nein, vermoegensverschiebung := .nein, wirkungWieEntziehung := .nein }

/-- As Eigentum an der Umwidmung: Eigentum geschützt, Gesetz vorhanden, Eingriff; alle übrigen Wertungen offen (Voreinstellung). -/
def fallA : Eingriffsfall :=
  { massnahme := umwidmung, eingriff := true, eigentumGeschuetzt := .ja, gesetzlicheGrundlage := .ja }

/-- Haupt: Die Umwidmung ist nach den Annahmen eine Eigentumsbeschränkung (nicht Enteignung); das öffentliche Interesse ist nicht entschieden: das Ergebnis ist `offen` an dieser Stufe. -/
theorem haupt_beschraenkung :
    pruefeEigentum fallA = { einordnung := .eigentumsbeschraenkung, ergebnis := .offen .ziel, entschaedigung := .offen } ∧
    umwidmung.istEnteignung = .nein := by
  decide

/-- Bei offenen Wertungen (nichts angenommen) bleibt alles offen: Die Einordnung ist `offen`, das Ergebnis `offen` am Schutzbereich, die Entschädigung `nichtModelliert`
    (bei offener Einordnung hat das Modell keinen Befund). Nie „Beschränkung“, nie „zulässig“. -/
theorem haupt_offen :
    pruefeEigentum { massnahme := {}, eingriff := true } =
      { einordnung := .offen, ergebnis := .offen .schutzbereich, entschaedigung := .nichtModelliert } := by
  decide

/-- Variante A: Mit Gesetz, öffentlichem Interesse und allen Teilen der Verhältnismäßigkeit `ja` ist die Beschränkung gerechtfertigt; ein Sonderopfer und eine gravierende, unverhältnismäßige Beschränkung sind verneint, daher ist eine Entschädigung `nichtGeboten`
    (**Umkehrschluss** aus G202/2020: der Rechtssatz sagt nur, wann sie geboten sein „kann“). -/
theorem variante_a_gerechtfertigt :
    pruefeEigentum
      { fallA with oeffentlichesInteresse := .ja, wirtschaftlicheInteressenBeruecksichtigt := .ja, wirtschaftlichZumutbar := .ja,
                   sonstigeAbwaegung := .ja, sonderopfer := .nein, gravierendUnverhaeltnismaessig := .nein } =
      { einordnung := .eigentumsbeschraenkung, ergebnis := .gerechtfertigt, entschaedigung := .nichtGeboten } := by
  decide

/-- Variante B: Die Gemeinde hat keine Interessenabwägung vorgenommen (Lesart: übrige Abwägung `nein`): unverhältnismäßig, verletzt; auch wenn das öffentliche Interesse bejaht ist. -/
theorem variante_b_ohne_abwaegung :
    (pruefeEigentum
      { fallA with oeffentlichesInteresse := .ja, wirtschaftlicheInteressenBeruecksichtigt := .ja, wirtschaftlichZumutbar := .ja,
                   sonstigeAbwaegung := .nein }).ergebnis = .verletzt .unverhaeltnismaessig := by
  decide

/-- Variante C: Der Straßenstreifen: Eigentumsrecht entzogen, Vermögensverschiebung: formelle Enteignung; die Entschädigung ist `nichtModelliert`; mit Gesetz und öffentlichem Interesse
    und bejahter Abwägung gerechtfertigt (die Abwägung ist hier die übrige Abwägung). -/
theorem variante_c_enteignung :
    pruefeEigentum
      { fallA with massnahme := abtretungVerkehrsflaeche, oeffentlichesInteresse := .ja, sonstigeAbwaegung := .ja } =
      { einordnung := .formelleEnteignung, ergebnis := .gerechtfertigt, entschaedigung := .nichtModelliert } ∧
    (pruefeEigentum { fallA with massnahme := abtretungVerkehrsflaeche, oeffentlichesInteresse := .ja, sonstigeAbwaegung := .offen }).ergebnis
      = .offen .verhaeltnismaessigkeit := by
  decide

/-- Variante D: Nur A wird getroffen (Sonderopfer `ja`): Eine Entschädigung kann von Verfassungs wegen geboten sein (`kannGeboten`); ist das Sonderopfer offen, bleibt sie `offen`; verneint (beides `nein`), ist sie `nichtGeboten` (**Umkehrschluss** aus G202/2020). -/
theorem variante_d_sonderopfer :
    (pruefeEigentum { fallA with sonderopfer := .ja }).entschaedigung = .kannGeboten ∧
    (pruefeEigentum { fallA with sonderopfer := .offen }).entschaedigung = .offen ∧
    (pruefeEigentum { fallA with sonderopfer := .nein, gravierendUnverhaeltnismaessig := .nein }).entschaedigung = .nichtGeboten := by
  decide

/-- Variante E: Ohne Gesetz ist der Eingriff verletzt, auch wenn das öffentliche Interesse und die Verhältnismäßigkeit offen sind. -/
theorem variante_e_ohne_gesetz :
    (pruefeEigentum { fallA with gesetzlicheGrundlage := .nein }).ergebnis = .verletzt .keineGesetzlicheGrundlage := by
  decide

end AustrianLawLean.Faelle.WidmungUndEigentum
