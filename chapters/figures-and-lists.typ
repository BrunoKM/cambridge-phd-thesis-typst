#import "../template.typ": subfigure, subfigure-ref
#import "../figures/fractal.typ": fractal

= My second chapter

== Reasonably long section title <section:short-title>

Figure~#ref(<fig:fractal>, supplement: none) shows a Sierpiński triangle drawn with CeTZ.

If you have trouble viewing this document contact Krishna at: #link("mailto:kks32@cam.ac.uk") or raise an issue at #link("https://github.com/kks32/phd-thesis-template/")

#figure(
  fractal(),
  kind: image,
  caption: [A Sierpiński triangle after five recursive subdivisions. At each step, the central triangle is removed and the construction is repeated in the three remaining triangles.],
) <fig:fractal>

#heading(level: 2, numbering: none, outlined: false)[Enumeration]
Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed vitae laoreet lectus. Donec lacus quam, malesuada ut erat vel, consectetur eleifend tellus. Aliquam non feugiat lacus. Interdum et malesuada fames ac ante ipsum primis in faucibus. Quisque a dolor sit amet dui malesuada malesuada id ac metus. Phasellus posuere egestas mauris, sed porta arcu vulputate ut. Donec arcu erat, ultrices et nisl ut, ultricies facilisis urna. Quisque iaculis, lorem non maximus pretium, dui eros auctor quam, sed sodales libero felis vel orci. Aliquam neque nunc, elementum id accumsan eu, varius eu enim. Aliquam blandit ante et ligula tempor pharetra. Donec molestie porttitor commodo. Integer rutrum turpis ac erat tristique cursus. Sed venenatis urna vel tempus venenatis. Nam eu rhoncus eros, et condimentum elit. Quisque risus turpis, aliquam eget euismod id, gravida in odio. Nunc elementum nibh risus, ut faucibus mauris molestie eu.
 Vivamus quis nunc nec nisl vulputate fringilla. Duis tempus libero ac justo laoreet tincidunt. Fusce sagittis gravida magna, pharetra venenatis mauris semper at. Nullam eleifend felis a elementum sagittis. In vel turpis eu metus euismod tempus eget sit amet tortor. Donec eu rhoncus libero, quis iaculis lectus. Aliquam erat volutpat. Proin id ullamcorper tortor. Fusce vestibulum a enim non volutpat. Nam ut interdum nulla. Proin lacinia felis malesuada arcu aliquet fringilla. Aliquam condimentum, tellus eget maximus porttitor, quam sem luctus massa, eu fermentum arcu diam ac massa. Praesent ut quam id leo molestie rhoncus. Praesent nec odio eget turpis bibendum eleifend non sit amet mi. Curabitur placerat finibus velit, eu ultricies risus imperdiet ut. Suspendisse lorem orci, luctus porta eros a, commodo maximus nisi.

Nunc et dolor diam. Phasellus eu justo vitae diam vehicula tristique. Vestibulum vulputate cursus turpis nec commodo. Etiam elementum sit amet erat et pellentesque. In eu augue sed tortor mollis tincidunt. Mauris eros dui, sagittis vestibulum vestibulum vitae, molestie a velit. Donec non felis ut velit aliquam convallis sit amet sit amet velit. Aliquam vulputate, elit in lacinia lacinia, odio lacus consectetur quam, sit amet facilisis mi justo id magna. Curabitur aliquet pulvinar eros. Cras metus enim, tristique ut magna a, interdum egestas nibh. Aenean lorem odio, varius a sollicitudin non, cursus a odio. Vestibulum ante ipsum primis in faucibus orci luctus et ultrices posuere cubilia Curae; 
#enum(
[The first topic is dull],
[The second topic is duller
#enum(
numbering: "(a)",
[The first subtopic is silly],
[The second subtopic is stupid],
)],
[The third topic is the dullest],
)
Morbi bibendum est aliquam, hendrerit dolor ac, pretium sem. Nunc molestie, dui in euismod finibus, nunc enim viverra enim, eu mattis mi metus id libero. Cras sed accumsan justo, ut volutpat ipsum. Nam faucibus auctor molestie. Morbi sit amet eros a justo pretium aliquet. Maecenas tempor risus sit amet tincidunt tincidunt. Curabitur dapibus gravida gravida. Vivamus porta ullamcorper nisi eu molestie. Ut pretium nisl eu facilisis tempor. Nulla rutrum tincidunt justo, id placerat lacus laoreet et. Sed cursus lobortis vehicula. Donec sed tortor et est cursus pellentesque sit amet sed velit. Proin efficitur posuere felis, porta auctor nunc. Etiam non porta risus. Pellentesque lacinia eros at ante iaculis, sed aliquet ipsum volutpat. Suspendisse potenti.

Ut ultrices lectus sed sagittis varius. Nulla facilisi. Nullam tortor sem, placerat nec condimentum eu, tristique eget ex. Nullam pretium tellus ut nibh accumsan elementum. Aliquam posuere gravida tellus, id imperdiet nulla rutrum imperdiet. Nulla pretium ullamcorper quam, non iaculis orci consectetur eget. Curabitur non laoreet nisl. Maecenas lacinia, lorem vel tincidunt cursus, odio lorem aliquet est, gravida auctor arcu urna id enim. Morbi accumsan bibendum ipsum, ut maximus dui placerat vitae. Nullam pretium ac tortor nec venenatis. Nunc non aliquet neque. 

#heading(level: 2, numbering: none, outlined: false)[Itemize]
#list(
[The first topic is dull],
[The second topic is duller
#list(
[The first subtopic is silly],
[The second subtopic is stupid],
)],
[The third topic is the dullest],
)

#heading(level: 2, numbering: none, outlined: false)[Description]
#terms(
terms.item([The first topic], [is dull]),
terms.item([The second topic], [is duller
#terms(
terms.item([The first subtopic], [is silly]),
terms.item([The second subtopic], [is stupid]),
)]),
terms.item([The third topic], [is the dullest]),
)

#pagebreak()

#heading(level: 2, outlined: false)[Hidden section]
*Lorem ipsum dolor sit amet*, _consectetur adipiscing elit_. In magna nisi, aliquam id blandit id, congue ac est. Fusce porta consequat leo. Proin feugiat at felis vel consectetur. Ut tempus ipsum sit amet congue posuere. Nulla varius rutrum quam. Donec sed purus luctus, faucibus velit id, ultrices sapien. Cras diam purus, tincidunt eget tristique ut, egestas quis nulla. Curabitur vel iaculis lectus. Nunc nulla urna, ultrices et eleifend in, accumsan ut erat. In ut ante leo. Aenean a lacinia nisl, sit amet ullamcorper dolor. Maecenas blandit, tortor ut scelerisque congue, velit diam volutpat metus, sed vestibulum eros justo ut nulla. Etiam nec ipsum non enim luctus porta in in massa. Cras arcu urna, malesuada ut tellus ut, pellentesque mollis risus.Morbi vel tortor imperdiet arcu auctor mattis sit amet eu nisi. Nulla gravida urna vel nisl egestas varius. Aliquam posuere ante quis malesuada dignissim. Mauris ultrices tristique eros, a dignissim nisl iaculis nec. Praesent dapibus tincidunt mauris nec tempor. Curabitur et consequat nisi. Quisque viverra egestas risus, ut sodales enim blandit at. Mauris quis odio nulla. Cras euismod turpis magna, in facilisis diam congue non. Mauris faucibus nisl a orci dictum, et tempus mi cursus.

Etiam elementum tristique lacus, sit amet eleifend nibh eleifend sed #footnote[My footnote goes blah blah blah! …]. Maecenas dapibu augue ut urna malesuada, non tempor nibh mollis. Donec sed sem sollicitudin, convallis velit aliquam, tincidunt diam. In eu venenatis lorem. Aliquam non augue porttitor tellus faucibus porta et nec ante. Proin sodales, libero vitae commodo sodales, dolor nisi cursus magna, non tincidunt ipsum nibh eget purus. Nam rutrum tincidunt arcu, tincidunt vulputate mi sagittis id. Proin et nisi nec orci tincidunt auctor et porta elit. Praesent eu dolor ac magna cursus euismod. Integer non dictum nunc.

#page(flipped: true, margin: (x: 37.125mm, y: 26.25mm))[

#heading(level: 2, numbering: none, outlined: false)[Subplots]
The third and fifth subdivisions appear in Fig.~#subfigure-ref(<fig:fractal-medium>) and Fig.~#subfigure-ref(<fig:fractal-fine>), respectively; the whole sequence is Fig.~#ref(<fig:examples>, supplement: none).

#v(1fr)
#figure(
  grid(
    columns: (1fr, 1fr, 1fr),
    column-gutter: 8mm,
    align: bottom,
    subfigure(box(height: 75mm, align(horizon, fractal(width: 60mm, depth: 1))), [One subdivision], "a", <fig:fractal-coarse>),
    subfigure(box(height: 75mm, align(horizon, fractal(width: 60mm, depth: 3))), [Three subdivisions], "b", <fig:fractal-medium>),
    subfigure(box(height: 75mm, align(horizon, fractal(width: 60mm, depth: 5))), [Five subdivisions], "c", <fig:fractal-fine>),
  ),
  kind: image,
  caption: [Successive subdivisions of the Sierpiński triangle],
) <fig:examples>
#v(1fr)

]
