"
I represent Baseline of AVL Tree
"
Class {
	#name : 'BaselineOfContainersAVLTree',
	#superclass : 'BaselineOf',
	#category : 'BaselineOfContainersAVLTree',
	#package : 'BaselineOfContainersAVLTree'
}

{ #category : 'baselines' }
BaselineOfContainersAVLTree >> baseline: spec [
	<baseline>

	spec for: #common do: [
		"Packages"
		spec package: 'Containers-AVLTree'.
		spec
			package: 'Containers-AVLTree-Tests'
			with: [ spec requires: #( 'Containers-AVLTree' ) ].
		spec
			package: 'Containers-AVLTree-Inspector'
			with: [ spec requires: #( 'Containers-AVLTree' ) ].
			
		"Groups"
		spec group: 'Tests' with: #( 'Containers-AVLTree-Tests' )].
	
	SystemVersion current major > 11 
		ifTrue: [ spec group: 'Core' with: #( 'Containers-AVLTree' 'Containers-AVLTree-Inspector' ) ]
		ifFalse:[ spec group: 'Core' with: #( 'Containers-AVLTree' ) ].

	spec group: 'default' with: #( 'Core' 'Tests' )  
]
